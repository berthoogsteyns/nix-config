# Global agent notes

## Shared state

The developer's running services, containers and uncommitted work are theirs, not test fixtures.

- Run test-only configuration (lowered limits, feature switches, fake credentials) on a second
  instance on its own port. If a running service had to be reconfigured anyway, restore its
  defaults before handing back and say so in the first line of the reply.
- Compare against a clean baseline with `git worktree add <scratch-dir> HEAD`, leaving the
  working tree and its uncommitted changes in place.
- Stop processes by PID (`ss -ltnp`, `pgrep -x <name>`). `pkill -f <pattern>` matches the agent's
  own shell when the pattern appears in the command line.
- Customer data (for example customer drawings under `~/Documents`) is for the developer's manual
  checks; tests and experiments use synthetic fixtures.
