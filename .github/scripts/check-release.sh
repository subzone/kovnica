#!/usr/bin/env bash
# Checks that the Claude plugin directory applies to the plugin/ folder, plus our own release rules.
# Usage: check-release.sh [released-ref]   With a ref, the version must be higher than the one there.
set -euo pipefail
dir=plugin
manifest=$dir/.claude-plugin/plugin.json
fail=0
err() { echo "FAIL: $*"; fail=1; }

version=$(jq -r .version "$manifest")
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || err "version '$version' is not x.y.z"
grep -qF "## $version" CHANGELOG.md || err "CHANGELOG.md has no entry for $version"

if [[ $# -gt 0 ]]; then
  # Releases up to 0.3.4 kept the plugin at the repository root.
  released=$({ git show "$1:$manifest" 2>/dev/null || git show "$1:.claude-plugin/plugin.json"; } | jq -er .version)
  highest=$(printf '%s\n%s\n' "$released" "$version" | sort -V | tail -1)
  [[ $version != "$released" && $highest == "$version" ]] || err "version $version is not higher than released $released"
fi

icon=$(jq -r '.icon // empty' "$manifest")
[[ -n $icon && -f $dir/$icon ]] || err "plugin.json has no icon, or the file is missing"
for key in documentationUrl supportUrl privacyPolicyUrl; do
  jq -e --arg key "$key" '.[$key] // "" | startswith("https://")' "$manifest" >/dev/null || err "plugin.json needs an https $key"
done

cmp -s LICENSE "$dir/LICENSE" || err "$dir/LICENSE differs from LICENSE"
[[ -z $(git ls-files -s -- "$dir" | awk '$1 != "100644"') ]] || err "executable file, symbolic link or submodule in $dir"

# A publisher without Verified status may ship only text and images.
text=0
while IFS= read -r file; do
  case ${file#"$dir"/} in
    .claude-plugin/plugin.json | LICENSE | README.md | agents/*.md | skills/*/*.md) ;;
    .claude-plugin/*.png) continue ;;
    *) err "the directory may refuse this file: $file" ;;
  esac
  size=$(wc -c <"$file")
  [[ $size -lt 262144 ]] || err "over 256 KiB: $file"
  text=$((text + size))
done < <(git ls-files -- "$dir")
[[ $text -le 512000 ]] || err "text files are over 500 KiB together"

refuse() {
  if git grep -nE "$2" -- "$dir" ':!*.png'; then err "$1"; fi
}
refuse "package launcher in the plugin" '\b(npx|bunx|uvx|pnpm dlx|yarn dlx|pipx run|uv run)\b'
refuse "download command in the plugin" '\b(curl|wget|git clone)\b'
refuse "shebang line in the plugin" '^#!'
refuse "command that uses a sign-in on the user's machine" '\bgh auth\b'
# $ARGUMENTS is the only variable that Claude Code fills in for a skill.
if git grep -nE '\$\{?[A-Za-z_]' -- "$dir" ':!*.png' | grep -vE '\$ARGUMENTS$'; then err "variable in the plugin"; fi

((fail == 0)) && echo "Release checks passed for $version"
exit "$fail"
