# FlareTuner

Support conservative tuning on Debian and Ubuntu with standard BBR and fq. Keep
kernel changes, BBRv2 and benchmarking outside the default scope. Treat live
sysctl and traffic-control changes as host operations. Use synthetic files and
mocked commands for local tests. Use a disposable supported VPS for authorized
real-host verification.

## Development And PR Workflow

Work in a dedicated task worktree from the verified target branch and preserve
unrelated user changes. Use atomic Conventional Commits. Before pushing or
opening a PR, verify with `bash scripts/check.sh` and obtain independent review
of the final HEAD against the target base. Record the reviewer or tool, base,
HEAD and outcome. Resolve review findings and review changes again.

Inspect automatic review for the current HEAD before merging. Keep known
findings and actual GitHub checks and approvals binding. If an automatic service
fails or is confirmed unavailable, record equivalent independent review. Use
rebase merge, then verify integration before cleaning up the task worktree.

## GitHub Actions Authorization

Keep repository Actions disabled. Enabling Actions or running a workflow
requires explicit authorization for that action. Verify repository settings
before remote writes. Use manual workflow definitions unless the user
authorizes automatic triggers.
