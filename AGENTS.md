# FlareTuner

Support conservative tuning on Debian and Ubuntu with standard BBR and fq. Keep
kernel changes, BBRv2 and benchmarking outside the default scope. Treat live
sysctl and traffic-control changes as host operations. Use synthetic files and
mocked commands for local tests. Use a disposable supported VPS for authorized
real-host verification.

## Development And PR Workflow

Work in a dedicated task worktree from the verified target branch and preserve
unrelated user changes. Use atomic Conventional Commits. Before pushing or
opening a PR, run `bash scripts/check.sh` and review the full diff from the
target base to the final HEAD with `codex review` or an equivalent independent
reviewer. Record the reviewer or tool, base, HEAD and result. Resolve findings
and review again when the base or submitted diff changes.

Let the configured remote review trigger automatically. Wait for an active
review of the current HEAD and resolve its findings. A failed or unavailable
service may be replaced with independent review of the same base, HEAD and
review type. Verify required GitHub checks and approvals, then rebase merge.
Verify integration before cleaning up the task worktree.

## GitHub Actions Authorization

Keep repository Actions disabled. Enabling Actions or running a workflow
requires explicit authorization for that action. Verify repository settings
before remote writes. Use manual workflow definitions unless the user
authorizes automatic triggers.
