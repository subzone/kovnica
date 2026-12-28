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
# The directory's text check matches words, so these are refused even in harmless sentences.
refuse "install step in the plugin" '\b([Ii]nstall|[Ii]nstalls|[Ii]nstalled|[Ii]nstalling)\b'
refuse "package manager in the plugin" '\b(npm|pnpm|yarn|pip|pipx|uv|brew|apt|cargo|gem)\b'
refuse "shell command in the plugin" '`(git|gh|claude|cd|export|sudo|bash|sh|chmod|rm|docker|terraform|aws) |\b(Bash|Write|Edit)\('
refuse "settings, credentials or agent file in the plugin" '(settings(\.local)?\.json|\.mcp\.json|\.claude/|~/\.|\.env\b|\.npmrc|\.netrc|CLAUDE\.md|AGENTS\.md)'
refuse "Claude Code option or hook in the plugin" '(--[a-z]+[A-Z-][A-Za-z-]*|\bavailableModels\b|\bpermissionMode\b|\bpermission mode|\b[Hh]ooks?\b|\b(SessionStart|SessionEnd|PreToolUse|PostToolUse|UserPromptSubmit|SubagentStop)\b|`model: |`/model)'
refuse "approval or model setting in the plugin" '(\bask(s|ed)? before (each|every) command\b|\b[Ss]ettings (probably )?limit\b|\b[Ss]hell commands?\b)'
refuse "password in the plugin" '\b[Pp]asswords?\b'
refuse "character code or window reference in the plugin" '(&#?[a-z0-9]+;|\bwindow\.[a-z]|\bdocument\.[a-z])'
# An update is refused if the text has any of these, even where the first version was accepted with them.
refuse_text() {
  if git grep -nE "$2" -- "$dir/skills" "$dir/agents"; then err "$1"; fi
}
refuse_text "web address in a skill or agent" 'https?://|\bwww\.|\b[Ww]eb address|\b[Dd]ownload'
refuse_text "file name with an ending, or other dotted name that looks like a web address" '[A-Za-z0-9_>-]\.[A-Za-z]{2,}'
refuse_text "code block in a skill or agent" '^ *(```|~~~)'
refuse_text "link in a skill or agent" '\]\('
refuse_text "name of a file that may hold web addresses" '\b(README|CHANGELOG|LICENSE)\b'
if git grep -nE '\$\{?[A-Za-z_0-9]' -- "$dir" ':!*.png'; then err "variable in the plugin"; fi

# The directory refuses an update that names a web address the live version does not have.
# Set this to the released commit each time the directory accepts a version. Now: 0.3.6.
live=2d9c98307b22ef66f3592370d23373ed2edc1abd
addresses() {
  git grep -hoIE '[a-z]+://[^][ )("'"'"'<>`,]+|([A-Za-z0-9_-]+\.)+[A-Za-z]{2,}' "$@" -- "$dir" ':!*.png' | sed 's/[.;:]*$//' | sort -u
}
if git cat-file -e "$live^{commit}" 2>/dev/null; then
  new=$(comm -13 <(addresses "$live") <(addresses))
  [[ -z $new ]] || err "address or dotted name that the live version does not have: ${new//$'\n'/, }"
else
  err "commit $live of the live version is missing, so addresses cannot be compared"
fi

((fail == 0)) && echo "Release checks passed for $version"
exit "$fail"
