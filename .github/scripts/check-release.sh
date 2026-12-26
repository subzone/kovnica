#!/usr/bin/env bash
# Checks that the Claude plugin directory applies, plus our own release rules.
# Usage: check-release.sh [released-ref]   With a ref, the version must be higher than the one there.
set -euo pipefail
fail=0
err() { echo "FAIL: $*"; fail=1; }

version=$(jq -r .version .claude-plugin/plugin.json)
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || err "version '$version' is not x.y.z"
grep -qF "## $version" CHANGELOG.md || err "CHANGELOG.md has no entry for $version"

if [[ $# -gt 0 ]] && released=$(git show "$1:.claude-plugin/plugin.json" 2>/dev/null | jq -er .version); then
  highest=$(printf '%s\n%s\n' "$released" "$version" | sort -V | tail -1)
  [[ $version != "$released" && $highest == "$version" ]] || err "version $version is not higher than released $released"
fi

icon=$(jq -r '.icon // empty' .claude-plugin/plugin.json)
[[ -n $icon && -f $icon ]] || err "plugin.json has no icon, or the file is missing"
for key in documentationUrl supportUrl privacyPolicyUrl; do
  jq -e --arg key "$key" '.[$key] // "" | startswith("https://")' .claude-plugin/plugin.json >/dev/null || err "plugin.json needs an https $key"
done

[[ $(git ls-files | wc -l) -le 512 ]] || err "more than 512 files"
[[ -z $(git ls-files -- 'bin/*') ]] || err "bin/ stops installs on claude.ai and Cowork"
[[ -z $(git ls-files -s | awk '$1 == "120000" || $1 == "160000"') ]] || err "symbolic links or submodules found"

while IFS= read -r file; do
  case $file in
    *.png | *.jpg | *.jpeg | *.gif | *.webp | *.woff | *.woff2 | *.ttf | *.otf) continue ;;
    *.DS_Store | *Thumbs.db | *desktop.ini) err "system file: $file" ;;
    package.json | *.npmrc | *.zip | *.pdf | *.ico | *.mcpb | *.dxt) err "held or blocked by the directory: $file" ;;
  esac
  [[ $(wc -c <"$file") -lt 262144 ]] || err "over 256 KiB: $file"
done < <(git ls-files)

launchers='\b(npx|bunx|uvx|pnpm dlx|yarn dlx|pipx run|uv run)\b'
if git grep -nE "$launchers" -- skills agents hooks commands workflows .mcp.json 2>/dev/null; then
  err "package launcher found in the plugin"
fi

((fail == 0)) && echo "Release checks passed for $version"
exit "$fail"
