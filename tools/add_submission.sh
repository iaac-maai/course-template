#!/usr/bin/env bash
# Link a student submission into this course repo as a git submodule.
#
#   tools/add_submission.sh <folder> <repo-name>
#   tools/add_submission.sh Session_1 2627-t2-xyz1-g03-data-exploration
#
# Checks the repo name follows <year>-<term>-<course>-g<NN>-<what-it-is>,
# that it lives in iaac-maai, then adds it at <folder>/submissions/g<NN>.
set -euo pipefail
ORG=iaac-maai
PATTERN='^[0-9]{4}-t[0-9]-[a-z0-9]+-g[0-9]{2}-[a-z0-9]+(-[a-z0-9]+)*$'

[ $# -eq 2 ] || { sed -n '2,8p' "$0"; exit 1; }
folder=${1%/}; repo=$2
[ -d "$folder/submissions" ] || { echo "No $folder/submissions/ folder in this repo."; exit 1; }
[[ $repo =~ $PATTERN ]] || { echo "'$repo' does not follow <year>-<term>-<course>-g<NN>-<what-it-is>. Ask the group to rename it."; exit 1; }
git ls-remote "https://github.com/$ORG/$repo.git" HEAD >/dev/null 2>&1 \
  || { echo "https://github.com/$ORG/$repo not found (wrong name, private, or on a personal profile)."; exit 1; }

group=$(sed -E 's/^.*-(g[0-9]{2})-.*$/\1/' <<<"$repo")
dest="$folder/submissions/$group"
[ -e "$dest" ] && { echo "$dest already exists."; exit 1; }

git submodule add -b main "https://github.com/$ORG/$repo.git" "$dest"
git commit -m "Add submission: $group ($repo)"
echo "Added $dest -> $repo. Push with: git push"
