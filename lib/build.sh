# shellcheck shell=bash
# Build-tool helpers for the release tasks: bld projects have a ./bld wrapper,
# Maven projects a pom.xml.

build_tool() {
  local root="${MISE_PROJECT_ROOT:-$PWD}"
  if [ -x "$root/bld" ]; then
    echo bld
  elif [ -f "$root/pom.xml" ]; then
    echo maven
  else
    echo "error: no ./bld or pom.xml in $root; cannot tell how to release" >&2
    return 1
  fi
}
