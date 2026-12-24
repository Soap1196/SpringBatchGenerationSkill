#!/usr/bin/env bash
# Copies the blank project spec into a project as batch-project-spec.md.
# Never overwrites an existing spec.
#
# Usage: copy-spec.sh [project-directory]   (default: current directory)
# Prints "created: <path>" or "exists: <path>". Exits non-zero on error.
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
template="$script_dir/../references/project-spec-template.md"
project_dir="${1:-.}"
target="$project_dir/batch-project-spec.md"

if [[ ! -f "$template" ]]; then
    echo "error: template not found: $template" >&2
    exit 1
fi
if [[ ! -d "$project_dir" ]]; then
    echo "error: project directory not found: $project_dir" >&2
    exit 1
fi

if [[ -e "$target" || -L "$target" ]]; then
    echo "exists: $target"
else
    cp -- "$template" "$target"
    echo "created: $target"
fi
