#!/usr/bin/env bash
# The release ritual, in one command, because its two halves were separable and
# that cost a release.
#
# `claude plugin tag ./plugin --push` pushes the TAG. It does not push the branch. The
# tagged commit then reaches the remote as a dangling object — `git ls-remote`
# resolves the tag, and the commit is on no branch. A git-based marketplace
# clones the default branch, so for as long as that lasts an installer gets the
# PREVIOUS release while the tag advertises the new one. It happened here on
# 2.2.1 and was caught by hand.
#
# Order matters and is the reason this is a script rather than a checklist:
# branch first, then tag. A tag that names a commit already on the published
# branch is never wrong; a branch that lags a tag is.
#
# Usage:  scripts/release.sh "one-line release message"
#         scripts/release.sh --dry-run "…"     everything except the pushes and the GitHub Release
#
# The last step creates the GitHub Release (title = version, notes = the
# CHANGELOG entry's body). A pushed tag alone does not change the "Latest"
# release on GitHub; 3.6.1 shipped that way and the Releases page still showed
# 3.6.0. gh is checked before anything is pushed, so a missing gh cannot leave
# a tag without its release.
set -uo pipefail
cd "$(dirname "$0")/.."

dry=0
[ "${1:-}" = "--dry-run" ] && { dry=1; shift; }
msg=${1:-}
# Anything left over is refused: "msg" --dry-run once published a release meant as a rehearsal.
case $msg in -*) msg= ;; esac
[ -n "$msg" ] && [ $# -eq 1 ] || { echo "usage: scripts/release.sh [--dry-run] \"release message\"" >&2; exit 2; }

step() { printf '\n\033[1m==> %s\033[0m\n' "$*"; }
die()  { printf '\nFAIL: %s\n' "$*" >&2; exit 1; }

version=$(sed -nE 's/.*"version"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' plugin/.claude-plugin/plugin.json | head -1)
name=$(sed -nE 's/.*"name"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/p' plugin/.claude-plugin/plugin.json | head -1)
tag="$name--v$version"
branch=$(git rev-parse --abbrev-ref HEAD)

step "Releasing $name $version as $tag from $branch"

step "Working tree is clean"
[ -z "$(git status --porcelain)" ] || die "dirty tree — commit or stash first"

step "On the default branch"
# A marketplace install clones the default branch, and check-claims.sh requires
# every tag to be reachable from it. Tagging from any other branch reproduces
# the 2.2.1 state this script exists to prevent: a tag on no published commit.
default=$(git symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null || true)
default=${default#origin/}; default=${default:-main}
[ "$branch" = "$default" ] || die "on '$branch', not '$default'. Merge the release there first, then run this from '$default'. (The default branch is read from origin/HEAD; if that names the wrong branch, run: git remote set-head origin -a)"

step "This version is not already tagged"
! git rev-parse -q --verify "refs/tags/$tag" >/dev/null || \
  die "$tag already exists. Bump the version in plugin.json and add a CHANGELOG entry first"

step "CHANGELOG documents this version, and it is the newest entry"
newest=$(grep -oE '^## \[[0-9]+\.[0-9]+\.[0-9]+\]' CHANGELOG.md | head -1 | tr -d '#[] ')
[ "$newest" = "$version" ] || \
  die "plugin.json says $version but the newest CHANGELOG entry is $newest. If work has landed since the last tag, it belongs under '## [Unreleased]' until you bump"

step "Nothing is left under [Unreleased]"
# CONTRIBUTING: tooling, CI and document fixes wait under [Unreleased] and are
# absorbed by the next release. Absorbing is an edit someone has to make; left
# undone, the release notes omit them and the section goes on describing work
# that has shipped.
left=$(awk '/^## \[Unreleased\]/ {on=1; next} on && /^## \[/ {exit} on' CHANGELOG.md | tr -d '[:space:]')
[ -z "$left" ] || die "CHANGELOG.md still has entries under '## [Unreleased]'. Move them into the [$version] entry (or delete the section) before releasing"

step "Something under plugin/ changed since the last release"
# CONTRIBUTING: a change that leaves plugin/ as it was gets no bump, because a
# bump makes every installed copy re-fetch. The version line itself is ignored.
prev=$(git describe --tags --abbrev=0 --match "$name--v*" HEAD 2>/dev/null || true)
if [ -n "$prev" ]; then
  # Any difference outside the manifest counts, including a rename, a mode change
  # or a binary file, none of which shows as a text line. Inside the manifest,
  # only the version line is ignored.
  changed=""
  git diff --quiet "$prev" HEAD -- plugin/ ':(exclude)plugin/.claude-plugin/plugin.json' || changed=yes
  [ -n "$changed" ] || changed=$(git diff "$prev" HEAD -- plugin/.claude-plugin/plugin.json | grep -E '^[+-]' | grep -vE '^(\+\+\+|---) ' | grep -vE '^[+-][[:space:]]*"version"[[:space:]]*:' || true)
  [ -n "$changed" ] || die "plugin/ is identical to $prev apart from the version. Tooling, CI and document changes ship under [Unreleased] without a bump"
fi

step "GitHub CLI is available and the CHANGELOG entry has a body"
command -v gh >/dev/null 2>&1 || die "gh is not on PATH; it creates the GitHub Release after the tag"
gh auth status >/dev/null 2>&1 || die "gh is not logged in (gh auth login)"
notes=$(mktemp)
trap 'rm -f "$notes"' EXIT
awk -v h="## [$version]" 'index($0, h) == 1 {on=1; next} on && /^## \[/ {exit} on' CHANGELOG.md > "$notes"
[ -n "$(tr -d '[:space:]' < "$notes")" ] || die "the CHANGELOG entry for $version has no body to use as release notes"

step "Invariant scripts"
for s in scripts/check-*.sh; do
  printf '  %-34s' "$(basename "$s")"
  out=$(bash "$s" 2>&1) && echo "PASS" || { echo "FAIL"; printf '%s\n' "$out" | head -10; die "$s"; }
done

step "Validators (these need the Claude Code CLI and do not run in CI)"
if command -v claude >/dev/null 2>&1; then
  printf '  %-34s' "validate . --strict (marketplace)"
  claude plugin validate . --strict >/dev/null 2>&1 && echo "PASS" || die "marketplace validator"
  printf '  %-34s' "validate ./plugin/skills --strict"
  claude plugin validate ./plugin/skills --strict >/dev/null 2>&1 && echo "PASS" || die "skills validator"
  printf '  %-34s' "validate plugin.json --strict"
  # Fatal like the other two. It used to be excused as "expected locally: an
  # untracked CLAUDE.local.md", which was true while the plugin root was the
  # repository root; the plugin root is plugin/ now, so a failure here is real.
  claude plugin validate plugin/.claude-plugin/plugin.json --strict >/dev/null 2>&1 && echo "PASS" || die "plugin.json validator"
else
  die "the claude CLI is not on PATH; the three validators are release checks and cannot be skipped"
fi

step "Always-on cost, for the record"
if command -v claude >/dev/null 2>&1; then
  claude --plugin-dir ./plugin plugin details "$name" 2>/dev/null | grep -E 'Always-on' || echo "  (not reported)"
fi

if [ "$dry" = "1" ]; then
  step "--dry-run: stopping before the branch push and the tag"
  echo "  would run: git push origin $branch"
  echo "  would run: claude plugin tag ./plugin -m \"$msg %s\" --push"
  echo "  would run: gh release create $tag --title $version --latest --verify-tag (notes: CHANGELOG $version, $(wc -l < "$notes" | tr -d ' ') lines)"
  exit 0
fi

# Branch BEFORE tag. This is the whole point of the script.
step "Pushing $branch"
git push origin "$branch" || die "branch push failed — nothing has been tagged, so nothing is inconsistent"

step "Tagging and pushing $tag"
claude plugin tag ./plugin -m "$msg %s" --push || die "tagging failed; the branch is pushed, so re-run once fixed"

step "Verifying the tag is reachable from the published branch"
git fetch --quiet origin
git merge-base --is-ancestor "$(git rev-parse "$tag^{}")" "origin/$default" || \
  die "$tag is not on origin/$default — run: git push origin $default"

step "Creating the GitHub Release"
if gh release view "$tag" >/dev/null 2>&1; then
  echo "  $tag already has a release; left as is"
else
  gh release create "$tag" --title "$version" --notes-file "$notes" --latest --verify-tag || \
    die "release creation failed; the branch and tag are pushed, so run: gh release create $tag --title $version --latest --verify-tag --notes-file <CHANGELOG $version body>"
fi

step "Done — $tag is published, on origin/$branch, and is the Latest release"
