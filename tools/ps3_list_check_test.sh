#!/bin/sh
# The game list's fetch on the host (tools/ps3_list_check_test.c): a list
# server whose key or name is refused over HTTPS ends the fetch, and the plain
# list is not asked. CC picks the compiler (default: cc).
set -e
cd "$(dirname "$0")/.."
CC=${CC:-cc}
mkdir -p build/ps3/tools
$CC -Wall -Wextra -Werror -Iport/ps3/include tools/ps3_list_check_test.c port/ps3/src/game_list_parse.c \
	-o build/ps3/tools/ps3_list_check_test
build/ps3/tools/ps3_list_check_test
grep -q 'game_list_after_https(1)' port/ps3/src/ps3_online.c && ! grep -q 'plain HTTP for the rest' port/ps3/src/ps3_online.c || {
	echo "$0: a list server refused over HTTPS must end the fetch" >&2
	exit 1
}
