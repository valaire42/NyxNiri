#!/usr/bin/env bash

set -uo pipefail

ROOT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
TMP_ROOT=""
ERRORS=0
SKIPPED=0

if [[ -t 1 ]]; then
    GREEN='\033[0;32m'
    YELLOW='\033[1;33m'
    RED='\033[0;31m'
    BLUE='\033[0;34m'
    RESET='\033[0m'
else
    GREEN='' YELLOW='' RED='' BLUE='' RESET=''
fi

cleanup() {
    if [[ -n "$TMP_ROOT" &&
          "$TMP_ROOT" == "${TMPDIR:-/tmp}"/nyxniri-validate.* &&
          -d "$TMP_ROOT" ]]; then
        rm -rf -- "$TMP_ROOT"
    fi
}
trap cleanup EXIT INT TERM

pass() {
    printf "${GREEN}[PASS]${RESET} %s\n" "$1"
}

fail() {
    printf "${RED}[FAIL]${RESET} %s\n" "$1" >&2
    ((ERRORS++))
}

skip() {
    printf "${YELLOW}[SKIP]${RESET} %s\n" "$1"
    ((SKIPPED++))
}

run_check() {
    local description=$1
    shift

    if "$@"; then
        pass "$description"
    else
        fail "$description"
    fi
}

require_command() {
    local command_name=$1
    if command -v "$command_name" >/dev/null 2>&1; then
        return 0
    fi

    fail "缺少必需命令: ${command_name}"
    return 1
}

check_conflict_markers() {
    if git -C "$ROOT_DIR" grep -n -E '^(<<<<<<<|=======|>>>>>>>)' -- .; then
        return 1
    fi
    return 0
}

check_last_commit_whitespace() {
    local parent
    parent=$(git -C "$ROOT_DIR" rev-parse HEAD^ 2>/dev/null) || return 0
    git -C "$ROOT_DIR" diff --check "$parent" HEAD
}

check_starship() {
    env \
        STARSHIP_CACHE="$TMP_ROOT/cache" \
        STARSHIP_CONFIG="$ROOT_DIR/v2/starship.toml" \
        TERM=xterm-256color \
        XDG_CACHE_HOME="$TMP_ROOT/cache" \
        starship prompt --status 0 >/dev/null
}

printf "${BLUE}NyxNiri validation${RESET}\n"
printf "Repository: %s\n\n" "$ROOT_DIR"

require_command git
require_command bash

run_check "工作区空白字符检查" git -C "$ROOT_DIR" diff --check
run_check "暂存区空白字符检查" git -C "$ROOT_DIR" diff --cached --check
run_check "最近提交空白字符检查" check_last_commit_whitespace
run_check "无未解决的合并冲突标记" check_conflict_markers

BASH_FILES=(
    "$ROOT_DIR/install.sh"
    "$ROOT_DIR"/lib/*.sh
    "$ROOT_DIR/v2/fish/clean-cache"
    "$ROOT_DIR/v2/niri/toggle-eyecare.sh"
    "$ROOT_DIR"/v2/noctalia/*.sh
)
run_check "Bash 语法" bash -n "${BASH_FILES[@]}"

if require_command fish; then
    FISH_FILES=(
        "$ROOT_DIR/v2/fish/config.fish"
        "$ROOT_DIR"/v2/fish/conf.d/*.fish
    )
    run_check "Fish 语法" fish --no-execute "${FISH_FILES[@]}"
fi

mapfile -d '' LUA_FILES < <(
    find "$ROOT_DIR/v2" "$ROOT_DIR/personal" -type f -name '*.lua' -print0
)
if require_command luac; then
    if [[ ${#LUA_FILES[@]} -gt 0 ]]; then
        run_check "Lua 语法" luac -p "${LUA_FILES[@]}"
    else
        skip "未发现 Lua 文件"
    fi
fi

TMP_ROOT=$(mktemp -d "${TMPDIR:-/tmp}/nyxniri-validate.XXXXXX")
mkdir -p "$TMP_ROOT/niri" "$TMP_ROOT/cache"
cp -a "$ROOT_DIR/v2/niri/." "$TMP_ROOT/niri/"
ln -sfn effects_normal.kdl "$TMP_ROOT/niri/effects.kdl"

if require_command niri; then
    run_check "Niri 配置" niri validate -c "$TMP_ROOT/niri/config.kdl"
fi

if require_command noctalia; then
    run_check \
        "Noctalia 配置" \
        noctalia config validate "$ROOT_DIR/v2/noctalia/noctalia-config.toml"
fi

if require_command starship; then
    run_check "Starship 配置" check_starship
fi

if command -v shellcheck >/dev/null 2>&1; then
    run_check "ShellCheck" shellcheck "${BASH_FILES[@]}"
else
    skip "ShellCheck 未安装"
fi

if command -v stylua >/dev/null 2>&1; then
    run_check "StyLua 格式" stylua --check "$ROOT_DIR/personal/nvim"
else
    skip "StyLua 未安装"
fi

if command -v taplo >/dev/null 2>&1; then
    run_check \
        "TOML 格式" \
        taplo check \
            "$ROOT_DIR/v2/noctalia/noctalia-config.toml" \
            "$ROOT_DIR/v2/starship.toml"
else
    skip "Taplo 未安装"
fi

echo
if [[ "$ERRORS" -gt 0 ]]; then
    printf "${RED}验证失败：%d 项失败，%d 项跳过。${RESET}\n" "$ERRORS" "$SKIPPED"
    exit 1
fi

printf "${GREEN}验证通过：0 项失败，%d 项跳过。${RESET}\n" "$SKIPPED"
