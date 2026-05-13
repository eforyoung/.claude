# Snapshot file
# Unset all aliases to avoid conflicts with functions
unalias -a 2>/dev/null || true
shopt -s expand_aliases
# Check for rg availability
if ! (unalias rg 2>/dev/null; command -v rg) >/dev/null 2>&1; then
  function rg {
  local _cc_bin="${CLAUDE_CODE_EXECPATH:-}"
  [[ -x $_cc_bin ]] || _cc_bin=/c/Users/efory/.local/bin/claude.exe
  if [[ ! -x $_cc_bin ]]; then command rg "$@"; return; fi
  if [[ -n $ZSH_VERSION ]]; then
    ARGV0=rg "$_cc_bin" "$@"
  elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]] || [[ "$OSTYPE" == "win32" ]]; then
    ARGV0=rg "$_cc_bin" "$@"
  elif [[ $BASHPID != $$ ]]; then
    exec -a rg "$_cc_bin" "$@"
  else
    (exec -a rg "$_cc_bin" "$@")
  fi
}
fi
export PATH='/c/Users/efory/bin:/mingw64/bin:/usr/local/bin:/usr/bin:/bin:/mingw64/bin:/usr/bin:/c/Users/efory/bin:/c/WINDOWS/system32:/c/WINDOWS:/c/WINDOWS/System32/Wbem:/c/WINDOWS/System32/WindowsPowerShell/v1.0:/c/WINDOWS/System32/OpenSSH:/c/Program Files/PuTTY:/c/Program Files/nodejs:/c/Program Files/GitHub CLI:/cmd:/c/Users/efory/AppData/Local/Programs/Python/Python312/Scripts:/c/Users/efory/AppData/Local/Programs/Python/Python312:/c/Users/efory/AppData/Local/Programs/Python/Launcher:/c/Users/efory/AppData/Local/Microsoft/WindowsApps:/c/Users/efory/AppData/Local/Programs/Antigravity/bin:/c/Users/efory/AppData/Local/Microsoft/WinGet/Links:/c/Users/efory/.local/bin:/c/Users/efory/AppData/Roaming/npm:/c/Users/efory/AppData/Local/Programs/Ollama:/c/Users/efory/.antigravity/extensions/ms-python.debugpy-2026.6.0-win32-x64/bundled/scripts/noConfigScripts:/usr/bin/vendor_perl:/usr/bin/core_perl:/c/Users/efory/.claude/plugins/cache/claude-plugins-official/superpowers/5.1.0/bin'
