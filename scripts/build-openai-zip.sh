#!/usr/bin/env bash
# Builds the ZIP to upload at platform.openai.com/plugins.
#
#   scripts/build-openai-zip.sh [output.zip]    # default: dist/ovrtone-openai-<version>.zip
#
# OpenAI reads plugin.json and mcp.json at the root. Claude reads .claude-plugin/ and .mcp.json, so those
# stay out of this ZIP. The skill is shared.
set -euo pipefail
cd "$(dirname "$0")/.."

version_of() { python3 -c 'import json, sys; print(json.load(open(sys.argv[1]))["version"])' "$1"; }
version="$(version_of plugin.json)"
claude_version="$(version_of .claude-plugin/plugin.json)"
if [[ "$version" != "$claude_version" ]]; then
  echo "plugin.json is $version but .claude-plugin/plugin.json is $claude_version. Make them match first." >&2
  exit 1
fi

out="${1:-dist/ovrtone-openai-$version.zip}"
mkdir -p "$(dirname "$out")"
rm -f "$out"
zip -qrX "$out" plugin.json mcp.json skills assets LICENSE -x '*.DS_Store'
echo "$out"
