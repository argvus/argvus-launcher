#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/../.." && pwd)"

die() {
	printf 'error: %s\n' "$1" >&2
	exit 1
}

require_command() {
	command -v "$1" >/dev/null 2>&1 || die "required command not found: $1"
}

require_command bash
require_command makepkg
require_command shellcheck

qmllint_bin="${QML_LINT:-/usr/lib/qt6/bin/qmllint}"
if [[ ! -x "$qmllint_bin" ]]; then
	qmllint_bin="$(command -v qmllint6 || true)"
fi
[[ -n "$qmllint_bin" && -x "$qmllint_bin" ]] || die \
	"Qt 6 qmllint not found (install qt6-declarative or set QML_LINT)"

qml_test_runner="${QML_TEST_RUNNER:-/usr/lib/qt6/bin/qmltestrunner}"
if [[ ! -x "$qml_test_runner" ]]; then
	qml_test_runner="$(command -v qmltestrunner6 || true)"
fi
[[ -n "$qml_test_runner" && -x "$qml_test_runner" ]] || die \
	"Qt 6 qmltestrunner not found (install qt6-declarative or set QML_TEST_RUNNER)"

cd "$ROOT_DIR"

shellcheck tools/sh/*.sh packaging/arch/common/*.sh src/usr/bin/argvus-launcher
bash -n tools/sh/*.sh packaging/arch/common/*.sh src/usr/bin/argvus-launcher
shellcheck src/usr/bin/argvus-snippets src/usr/bin/argvus-ssh src/usr/bin/argvus-git tests/config-bin.sh tests/git.sh
bash tests/config-bin.sh
bash tests/git.sh

"$qmllint_bin" src/usr/share/argvus/launcher/quickshell/*.qml
# CI containers have no display.
QT_QPA_PLATFORM="${QT_QPA_PLATFORM:-offscreen}" "$qml_test_runner" -input tests/qml

metadata() {
	bash -c '
		source "$1"
		printf "%s\n" "$pkgname" "$pkgver" "$pkgrel" "$pkgdesc"
		printf "%s\n" "${arch[*]}" "${license[*]}" "${depends[*]}"
		printf "%s\n" "${makedepends[*]}" "${options[*]}"
	' bash "$1"
}

remote_metadata="$(metadata packaging/arch/remote/PKGBUILD)"
local_metadata="$(metadata packaging/arch/local/PKGBUILD)"
[[ "$remote_metadata" == "$local_metadata" ]] || die \
	"remote and local PKGBUILD metadata is out of sync"

for pkgbuild_dir in packaging/arch/remote packaging/arch/local; do
	pkgbuild="$pkgbuild_dir/PKGBUILD"
	[[ -f "$pkgbuild" ]] || die "missing $pkgbuild"
	(
		cd "$pkgbuild_dir"
		makepkg -p PKGBUILD --printsrcinfo >/dev/null
	)
done

git diff --check
printf 'Validation OK\n'
