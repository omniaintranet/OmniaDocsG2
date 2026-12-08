#!/usr/bin/env bash
# Offline test for generate-release-notes.sh: a release whose issues do not fit one prompt goes out in
# batches, each under the prompt budget, and the merged result passes the usual checks. A fake
# `copilot` stands in for the model; nothing is sent anywhere. Run from anywhere.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$repo_root"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

failures=0
fail() { echo "FAIL: $*" >&2; failures=$((failures + 1)); }
pass() { echo "ok: $*"; }

mkdir -p "$test_dir/bin"

# The fake model: logs the size of each prompt, then accounts for every issue named in the prompt with
# one bullet each. FAKE_DROP_ISSUE leaves one issue out of its first answer (not of a follow-up).
# FAKE_PENDING lists issue numbers (comma-separated) it marks security-sensitive; it still returns
# the old per-issue suggestedText for them, to prove the script drops it.
cat > "$test_dir/bin/copilot" <<'FAKE'
#!/usr/bin/env bash
prompt=$(cat)
printf '%s\n' "${#prompt}" >> "$FAKE_LOG"
case "$prompt" in
  *"Release-note bullets already written"*) printf 'context\n' >> "$FAKE_LOG.context" ;;
esac
list=$(printf '%s\n' "$prompt" | sed -n 's/^- The release data holds [0-9]* issue(s): \(.*\)\. Before returning.*/\1/p')
drop="${FAKE_DROP_ISSUE:-}"
case "$prompt" in *"did not account for"*) drop="" ;; esac
pending="${FAKE_PENDING:-}"
answer=$(jq -n --arg list "$list" --arg drop "$drop" --arg pending "$pending" '
  ($pending | split(",") | map(select(length > 0))) as $p
  | ($list | split(", ") | map(select(. != $drop)) | map(capture("^(?<r>.+)#(?<n>[0-9]+)$"))) as $issues
  | {
      bullets: [$issues[] | select(.n as $n | any($p[]; . == $n) | not) |
        {
          text: "- Fixed problem \(.n) in the area.",
          category: "Other",
          sourceIssues: [{repositoryWithOwner: .r, number: (.n | tonumber)}]
        }],
      omittedIssues: [],
      pendingReviewIssues: [$issues[] | select(.n as $n | any($p[]; . == $n)) |
        {
          repositoryWithOwner: .r,
          number: (.n | tonumber),
          reason: "Manual security review required",
          suggestedText: "- Improved security of problem \(.n)"
        }]
    }')
# FAKE_MODE=garbage: never an answer. garbage-once: no answer to the first request only.
# cut-off-and-again: a fenced block that stops in the middle, then the whole answer again (7.12.12).
case "${FAKE_MODE:-}" in
  reference-period)
    answer=$(jq '.bullets |= map(.text += " (#\(.sourceIssues[0].number + 59000)).")' <<< "$answer")
    ;;
  garbage) echo "Sorry, I could not produce the release notes."; exit 0 ;;
  garbage-once)
    if [ ! -e "$FAKE_LOG.garbage" ]; then
      : > "$FAKE_LOG.garbage"
      echo "Sorry, I could not produce the release notes."
      exit 0
    fi
    ;;
  cut-off-and-again)
    printf '```json\n'
    printf '%s\n' "$answer" | head -n 9
    printf '\n\n\n```json\n%s\n```\n' "$answer"
    exit 0
    ;;
esac
# Reproduce 7.12.16 batch 2: six public sources, one omitted and six pending,
# plus the source-free general security bullet that only the script should add.
case "${FAKE_MODE:-}" in
  batch-*)
    if [ "$(wc -l < "$FAKE_LOG")" -eq 2 ]; then
      answer=$(jq '
        .bullets as $b
        | {
            bullets: ($b[:6] + [{text: "- General security improvements",
                                 category: "Security", sourceIssues: []}]),
            omittedIssues: [($b[6].sourceIssues[0] + {reason: "Internal maintenance"})],
            pendingReviewIssues: [$b[7:][] | .sourceIssues[0] + {reason: "Manual security review required"}]
          }
      ' <<< "$answer")
      case "$FAKE_MODE" in
        batch-missing) answer=$(jq '.pendingReviewIssues |= .[1:]' <<< "$answer") ;;
        batch-unsourced) answer=$(jq 'del(.bullets[0].sourceIssues) | .bullets[0].text = "- PRIVATE_TEXT_NEVER_LOG"' <<< "$answer") ;;
        batch-arbitrary) answer=$(jq '.bullets[-1].text = "- A different security summary"' <<< "$answer") ;;
        batch-unknown) answer=$(jq '.bullets[0].sourceIssues[0].number = 9999' <<< "$answer") ;;
        batch-conflict) answer=$(jq '.pendingReviewIssues += [(.bullets[0].sourceIssues[0] + {reason: "Manual review"})]' <<< "$answer") ;;
        batch-duplicate) answer=$(jq '.pendingReviewIssues += [.pendingReviewIssues[0]]' <<< "$answer") ;;
      esac
    fi
    ;;
esac
printf '%s\n' "$answer"
FAKE
chmod +x "$test_dir/bin/copilot"

cat > "$test_dir/bin/rules" <<'FAKE'
#!/usr/bin/env bash
echo "Stand-in for the documentation review rules."
FAKE
chmod +x "$test_dir/bin/rules"

# make_release <count> <body words> <file>: <count> issues, each with a long body and long comments.
make_release() {
  jq -n --argjson count "$1" --argjson words "$2" '
    ([range(0; $words) | "word\(.)"] | join(" ")) as $text
    | {releases: [{
        statusId: "x",
        statusName: "Wait for RN - Omnia 7.99.1 / WCM 7.99.1",
        issues: [range(1; $count + 1) | {
          number: .,
          title: "Issue \(.)",
          body: $text,
          url: "https://github.com/omniaintranet/OmniaMono/issues/\(.)",
          updatedAt: "2026-11-12T00:00:00Z",
          labels: ["bug"],
          comments: [range(0; 4) | {author: "tester", createdAt: "2026-11-12T00:00:00Z", body: $text}],
          repository: "OmniaMono",
          repositoryWithOwner: "omniaintranet/OmniaMono"
        }]
      }]}
  ' > "$3"
}

# run_generate <name> <release file> [VAR=value ...]: runs the script in its own folder; sets
# $run_dir, $run_log and $run_status.
run_generate() {
  local name="$1" release="$2"
  shift 2
  run_dir="$test_dir/$name"
  mkdir -p "$run_dir"
  cp "$release" "$run_dir/release-issues.json"
  cp .github/skills/hotfix-release-notes/categories.txt "$run_dir/categories.txt"
  : > "$run_dir/prompts.log"
  run_log="$run_dir/output.log"
  run_status=0
  # The script keeps its files in /tmp; run a copy that keeps them in the run folder instead (the same
  # rewrite test-release-review.py does), so the test never touches a real /tmp/release-issues.json.
  sed "s#/tmp/#$run_dir/#g" .github/scripts/hotfix-release-notes/generate-release-notes.sh > "$run_dir/generate-release-notes.sh"
  cp .github/scripts/hotfix-release-notes/wait-for-rn-lib.sh .github/scripts/hotfix-release-notes/wait-for-rn-pattern.txt "$run_dir/"
  env "$@" \
    PATH="$test_dir/bin:$PATH" \
    CATEGORIES_FILE="$run_dir/categories.txt" \
    PYTHON="$test_dir/bin/rules" \
    FAKE_LOG="$run_dir/prompts.log" \
    bash "$run_dir/generate-release-notes.sh" > "$run_log" 2>&1 || run_status=$?
}

budget_chars() { echo $((PROMPT_TOKEN_BUDGET * CHARS_PER_TOKEN)); }
export PROMPT_TOKEN_BUDGET=90000 CHARS_PER_TOKEN=3
limit=$(budget_chars)

# 1. A release that fits one request: one request, no batch context, nothing about batches in the log.
make_release 3 200 "$test_dir/small.json"
run_generate small "$test_dir/small.json"
[ "$run_status" -eq 0 ] || { fail "small release failed"; cat "$run_log" >&2; }
[ "$(wc -l < "$run_dir/prompts.log")" -eq 1 ] && pass "small release: one request" || fail "small release: expected one request"
[ ! -e "$run_dir/prompts.log.context" ] && pass "small release: prompt carries no batch context" || fail "small release: unexpected batch context"
grep -q "go in one request" "$run_log" && fail "small release: batching message printed" || pass "small release: no batching message"
[ "$(grep -c '^- ' "$run_dir/generated-release-notes.rst")" -eq 3 ] && pass "small release: three bullets" || fail "small release: wrong bullet count"
grep -q '^- General performance and security improvements' "$run_dir/generated-release-notes.rst" &&
  fail "small release: general bullet without security issues" || pass "small release: no general bullet"

# 2. A release over the budget (57 issues, as in the failed run): several requests, each under the budget.
make_release 57 300 "$test_dir/large.json"
single_prompt_estimate=$(jq -c . "$test_dir/large.json" | wc -m)
[ "$single_prompt_estimate" -gt "$limit" ] || fail "large fixture is not over the budget ($single_prompt_estimate <= $limit)"
run_generate large "$test_dir/large.json"
[ "$run_status" -eq 0 ] || { fail "large release failed"; tail -20 "$run_log" >&2; }
requests=$(wc -l < "$run_dir/prompts.log")
[ "$requests" -gt 1 ] && [ "$requests" -lt 10 ] && pass "large release: $requests requests" || fail "large release: expected a few requests, got $requests"
too_big=$(awk -v limit="$limit" '$1 > limit' "$run_dir/prompts.log" | wc -l)
[ "$too_big" -eq 0 ] && pass "large release: every prompt within $limit characters" || fail "large release: $too_big prompt(s) over $limit characters"
[ "$(grep -c '^- ' "$run_dir/generated-release-notes.rst")" -eq 57 ] && pass "large release: 57 bullets in the notes" || fail "large release: wrong bullet count"
jq -e '[.bullets[].sourceIssues[].number] | sort == [range(1; 58)]' "$run_dir/release-notes-audit.json" >/dev/null &&
  pass "large release: every issue accounted for once" || fail "large release: audit does not account for every issue"
grep -q "Generated release notes passed" "$run_log" && pass "large release: validation passed" || fail "large release: validation did not pass"
[ -e "$run_dir/prompts.log.context" ] && pass "large release: later batches carry the bullets already written" || fail "large release: no batch context"

# 3. A follow-up for a missing issue also works with batches (issue 5 missing from the first answer).
run_generate followup "$test_dir/large.json" FAKE_DROP_ISSUE=omniaintranet/OmniaMono#5
[ "$run_status" -eq 0 ] || { fail "follow-up run failed"; tail -20 "$run_log" >&2; }
grep -q "Asking Copilot about only those issues" "$run_log" && pass "follow-up: missing issue asked again" || fail "follow-up: no follow-up request"
[ "$(grep -c '^- ' "$run_dir/generated-release-notes.rst")" -eq 57 ] && pass "follow-up: 57 bullets in the notes" || fail "follow-up: wrong bullet count"

# 4. One issue larger than a whole request is shortened for the model; the run still succeeds.
make_release 1 120000 "$test_dir/huge.json"
run_generate huge "$test_dir/huge.json"
[ "$run_status" -eq 0 ] || { fail "huge issue run failed"; tail -20 "$run_log" >&2; }
[ "$(wc -l < "$run_dir/prompts.log")" -eq 1 ] && [ "$(head -n1 "$run_dir/prompts.log")" -le "$limit" ] &&
  pass "huge issue: shortened to fit one request" || fail "huge issue: prompt over the budget"

# 5. A smaller budget batches a small release too, and the batches are sized by the budget.
run_generate tight "$test_dir/small.json" PROMPT_TOKEN_BUDGET=6000
[ "$run_status" -eq 0 ] || { fail "tight budget run failed"; tail -20 "$run_log" >&2; }
[ "$(wc -l < "$run_dir/prompts.log")" -gt 1 ] && pass "tight budget: several requests" || fail "tight budget: expected several requests"

# 6. The issue cap: small issues that fit the budget still go out 20 at a time.
make_release 50 20 "$test_dir/many-small.json"
run_generate cap "$test_dir/many-small.json"
[ "$run_status" -eq 0 ] || { fail "cap run failed"; tail -20 "$run_log" >&2; }
[ "$(wc -l < "$run_dir/prompts.log")" -eq 3 ] && pass "issue cap: 50 issues in 3 requests" || fail "issue cap: expected 3 requests"
[ "$(grep -o "sending batch [0-9]* with [0-9]*" "$run_log" | awk '{print $5}' | sort -n | tail -n1)" -le 20 ] &&
  pass "issue cap: no batch over 20 issues" || fail "issue cap: a batch holds more than 20 issues"

# 7. An answer that streams a cut-off block and then the whole answer again is read (7.12.12).
run_generate cutoff "$test_dir/small.json" FAKE_MODE=cut-off-and-again
[ "$run_status" -eq 0 ] || { fail "cut-off answer run failed"; tail -20 "$run_log" >&2; }
[ "$(grep -c '^- ' "$run_dir/generated-release-notes.rst")" -eq 3 ] && pass "cut-off answer: the complete block was used" || fail "cut-off answer: wrong bullet count"

# 8. An unusable answer is asked for again once; a second one stops the run with the answer in the log file.
run_generate retry "$test_dir/small.json" FAKE_MODE=garbage-once
[ "$run_status" -eq 0 ] || { fail "retry run failed"; tail -20 "$run_log" >&2; }
[ "$(wc -l < "$run_dir/prompts.log")" -eq 2 ] && grep -q "asking again" "$run_log" && pass "retry: asked again after an unusable answer" || fail "retry: expected a second request"
run_generate giveup "$test_dir/small.json" FAKE_MODE=garbage
[ "$run_status" -ne 0 ] && [ "$(wc -l < "$run_dir/prompts.log")" -eq 2 ] && grep -q "Giving up" "$run_log" &&
  pass "retry: gives up after two attempts" || fail "retry: expected two requests, then a failure"
[ -s "$run_dir/copilot-release-notes-response.txt" ] && pass "retry: the raw answers are kept for the upload" || fail "retry: no response file kept"

# 9. Security-sensitive issues: exactly one general bullet, no per-issue security wording in the notes.
run_generate pending "$test_dir/small.json" FAKE_PENDING=2,3
[ "$run_status" -eq 0 ] || { fail "pending run failed"; cat "$run_log" >&2; }
[ "$(grep -c '^- General performance and security improvements' "$run_dir/generated-release-notes.rst")" -eq 1 ] &&
  pass "pending: exactly one general bullet" || fail "pending: expected exactly one general bullet"
[ "$(grep -c '^- ' "$run_dir/generated-release-notes.rst")" -eq 2 ] &&
  pass "pending: one public bullet plus the general one" || fail "pending: wrong bullet count"
jq -e '.pendingReviewIssues | length == 2' "$run_dir/release-notes-audit.json" >/dev/null &&
  pass "pending: two issues held for review" || fail "pending: wrong pending count"
jq -e '[.pendingReviewIssues[] | has("suggestedText")] | any | not' "$run_dir/release-notes-audit.json" >/dev/null &&
  pass "pending: stale per-issue suggestedText dropped" || fail "pending: suggestedText survived in the audit"
grep -q "Improved security of problem" "$run_dir/generated-release-notes.rst" &&
  fail "pending: per-issue security wording in the notes" || pass "pending: no per-issue security wording"

# 10. Batched with security-sensitive issues across batches: still exactly one general bullet.
run_generate pending-batched "$test_dir/large.json" FAKE_PENDING=5,25,45
[ "$run_status" -eq 0 ] || { fail "pending batched run failed"; tail -20 "$run_log" >&2; }
[ "$(grep -c '^- General performance and security improvements' "$run_dir/generated-release-notes.rst")" -eq 1 ] &&
  pass "pending batched: one general bullet across batches" || fail "pending batched: general bullet count wrong"
[ "$(grep -c '^- ' "$run_dir/generated-release-notes.rst")" -eq 55 ] &&
  pass "pending batched: 54 public bullets plus the general one" || fail "pending batched: wrong bullet count"
jq -e '.pendingReviewIssues | length == 3' "$run_dir/release-notes-audit.json" >/dev/null &&
  pass "pending batched: three issues held for review" || fail "pending batched: wrong pending count"
jq -e '([.pendingReviewIssues[].number] | sort) == [5, 25, 45]' "$run_dir/release-notes-audit.json" >/dev/null &&
  pass "pending batched: the held issues are 5, 25 and 45" || fail "pending batched: wrong issues held"
jq -e '([.bullets[].sourceIssues[].number] | sort) == ([range(1; 58)] - [5, 25, 45])' "$run_dir/release-notes-audit.json" >/dev/null &&
  pass "pending batched: held issues stay out of public bullets" || fail "pending batched: a held issue leaked into a bullet"

# 11. The failed 7.12.16 answer shape must pass without a retry. Synthetic data only.
make_release 52 20 "$test_dir/batch-audit.json"
run_generate batch-general "$test_dir/batch-audit.json" MAX_ISSUES_PER_REQUEST=13 FAKE_MODE=batch-general
[ "$run_status" -eq 0 ] || { fail "batch audit: failed-run answer shape rejected"; tail -20 "$run_log" >&2; }
[ "$(wc -l < "$run_dir/prompts.log")" -eq 4 ] && pass "batch audit: four batches, no retry" || fail "batch audit: unexpected retry"
grep -Fq "Removed 1 source-free general security bullet" "$run_log" &&
  pass "batch audit: removed general bullet logged by count" || fail "batch audit: no removal log"
[ "$(grep -c '^- General performance and security improvements' "$run_dir/generated-release-notes.rst")" -eq 1 ] &&
  pass "batch audit: exactly one general bullet" || fail "batch audit: wrong general bullet count"
jq -e '
  (.bullets | length) == 46 and (.omittedIssues | length) == 1 and (.pendingReviewIssues | length) == 6
  and ([.bullets[].sourceIssues[].number, .omittedIssues[].number, .pendingReviewIssues[].number] | sort) == [range(1; 53)]
' "$run_dir/release-notes-audit.json" >/dev/null &&
  pass "batch audit: all 52 issues accounted for" || fail "batch audit: incomplete source accounting"

# 12. Dropping the general bullet must not relax ordinary sources or whole-release accounting.
for mode in missing unsourced arbitrary unknown conflict duplicate; do
  run_generate "batch-$mode" "$test_dir/batch-audit.json" MAX_ISSUES_PER_REQUEST=13 MAX_FOLLOW_UPS=0 MAX_REQUEST_ATTEMPTS=1 "FAKE_MODE=batch-$mode"
  [ "$run_status" -ne 0 ] && pass "batch $mode: rejected" || fail "batch $mode: accepted invalid audit"
  case "$mode" in
    missing) diagnostic="Missing from the audit: omniaintranet/OmniaMono#21" ;;
    unsourced) diagnostic="bullets[0].sourceIssues: must contain at least one source issue" ;;
    arbitrary) diagnostic="bullets[6].sourceIssues: must contain at least one source issue" ;;
    unknown) diagnostic="names issues that are not in that batch: omniaintranet/OmniaMono#9999" ;;
    conflict) diagnostic="In a bullet and also omitted or pending review: omniaintranet/OmniaMono#14" ;;
    duplicate) diagnostic="Listed more than once under omittedIssues or pendingReviewIssues: omniaintranet/OmniaMono#21" ;;
  esac
  grep -Fq "$diagnostic" "$run_log" && pass "batch $mode: clear diagnostic" || { fail "batch $mode: missing diagnostic"; tail -12 "$run_log" >&2; }
  if [ "$mode" = unsourced ]; then
    grep -Fq "sourceIssueReferences=5" "$run_log" && pass "batch unsourced: numeric source count" || fail "batch unsourced: source count not computed"
    grep -Fq "PRIVATE_TEXT_NEVER_LOG" "$run_log" && fail "batch unsourced: diagnostic leaked bullet text" || pass "batch unsourced: diagnostic contains no bullet text"
  fi
done

# 13. Sentence punctuation after customer references survives batching and strict verification.
make_release 52 20 "$test_dir/reference-period-source.json"
jq '.releases[0].issues |= map(.body += " https://support.example/agent/tickets/\(.number + 59000)")' \
  "$test_dir/reference-period-source.json" > "$test_dir/reference-period.json"
run_generate reference-period "$test_dir/reference-period.json" MAX_ISSUES_PER_REQUEST=13 FAKE_MODE=reference-period
[ "$run_status" -eq 0 ] || { fail "reference placement: batched run failed"; tail -15 "$run_log" >&2; }
[ "$(wc -l < "$run_dir/prompts.log")" -eq 4 ] && pass "reference placement: four batches, no retry" || fail "reference placement: unexpected retry"
grep -Fq "Normalized customer-reference placement on 52 bullet(s)." "$run_log" &&
  pass "reference placement: count-only normalization log" || fail "reference placement: missing normalization log"
jq -e '
  (.bullets | length) == 52
  and all(.bullets[]; . as $b | .text == "- Fixed problem \($b.sourceIssues[0].number) in the area. (#\($b.sourceIssues[0].number + 59000))")
  and ([.bullets[].sourceIssues[].number] | sort) == [range(1; 53)]
' "$run_dir/release-notes-audit.json" >/dev/null &&
  pass "reference placement: verified suffixes and all sources retained" || fail "reference placement: audit changed incorrectly"
grep -Fq "Generated release notes passed" "$run_log" &&
  pass "reference placement: strict validator passed" || fail "reference placement: validation did not pass"

if [ "$failures" -gt 0 ]; then
  echo "$failures check(s) failed." >&2
  exit 1
fi

echo "All batching checks passed."
