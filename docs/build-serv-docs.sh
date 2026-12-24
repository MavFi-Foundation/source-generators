#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
docfx metadata "$script_dir/docfx.json"
docfx build "$script_dir/docfx.json"
docfx serve "$script_dir/../_site"