# workspace

Manage tmuxinator-based development workspaces in iTerm2. Launch, focus, kill, and relaunch projects with automatic window positioning across multiple displays.

## Installation

```bash
brew install zdennis/bin/workspace
```

After installing, run setup:

```bash
workspace init      # install tmuxinator templates
workspace doctor    # verify all dependencies
```

## Quick Start

```bash
# Launch projects in arranged iTerm windows
workspace launch my-notes work-notes billing

# Start a worktree-based workflow from a JIRA key or PR URL
workspace start PROJ-123
workspace start https://github.com/owner/repo/pull/471

# Focus a project's window
workspace focus my-notes

# Stop every active project
workspace stop --all
```

## Commands

| Command | Description |
|---------|-------------|
| `add <path>` | Add a tmuxinator config for a project directory and install the agent's session hooks in it |
| `agent` | Drive a workspace agent: `agent run "prompt"`, `agent status request\|post` |
| `agent-run` | Send a message to a running agent, or type into a pane (command, inject, restart, send); `send --when-idle` queues it until the agent's turn ends, `--clear-first` clears the conversation before typing, and `queue list`/`queue cancel` manage queued prompts |
| `agentd` | Run the long-lived workspace agent daemon for a project, or replace it (`agentd restart`); it recovers a Claude Code agent whose turn ended on an API error (`agent.recovery.enabled`, on by default), and marks a pane whose turn has hung: busy with no hook event for `workflows.turn_stuck_after` (default 30 minutes); `workflows.turn_stuck` is `ask` (tell you) or `interrupt` (press Escape once); after an upgrade an idle daemon replaces itself with the installed version (as do `launch`, `start` and `agentd --ensure`), leaving a busy one until it is idle, and its log rotates at 10 MB |
| `ai` | Show a workspace's AI panes and the command that would restart each (`list`, `status`), or restart one (`restart`): the agent daemon stops the agent and types its kind's resume line, so the conversation picks up where it left off (`--pane`, `--force` yields to an unsubmitted draft or a mid-turn agent, `--resume ID`, `--wait`, `--timeout`); the fresh-conversation variant is `agent-run restart`. `monitor` starts a second agent that checks the main agent pane every five minutes and nudges it when idle; a template opts in with `{{MONITOR_COMMAND}}` |
| `alfred` | Manage the Alfred workflow for workspace focus |
| `ask` | Record a question an unattended agent hit, with its default; list/answer them (this workspace's, or `ask [WS]`) |
| `binding` | Bind a pane to a workflow run, PR review or play, so it survives `/clear` and compaction |
| `bundle` | Install a team's workflows, step libraries, library entries and project settings from one directory or one GitHub commit (`bundle install`, which lists every new or changed command and writes nothing until `--yes`); `bundle list` names what is missing or edited, `bundle remove` takes out only what the bundle installed; hooks, allow rules and settings that loosen a permission are refused |
| `capabilities` | Print what this CLI supports, as feature revisions (for scripts and the UI) |
| `capture` | Print a tmux pane's scrollback buffer to stdout; `--json` gives one capped, machine-readable read of the named pane, and `--follow --json` streams line diffs as the pane changes |
| `cleanup` | Detect and remove zombie sessions from state (`--dry-run` reports only); `--leftovers` instead closes the questions, inbox items and queue items of workspaces that no longer exist (not undoable, so try `--leftovers --dry-run` first) |
| `cockpit` | A full-pane, live view of the digest's open situations, with keys to focus, peek, resume, approve, unpause, mark inbox items done and answer asks; a Work section lists running and queued work, with keys to pause, hold, release, skip and move an item to the top; the first frame comes at once from saved state; `--once` prints one frame |
| `config` | Show, validate, set, get, unset, edit or describe project or global configuration; `get` notes when another config layer holds the value |
| `current` | Print the workspace project name for the current directory |
| `daemon` | List (with each daemon's version and whether it runs older code than the installed one), show, restart (one or all), read the log of agent daemons, or `watch` a workspace's workflow runs as they happen |
| `deactivate` | Deactivate Claude in a project's tmux pane (sends Ctrl-C) |
| `dev` | Start, stop, or inspect the repo's single dev environment (`devenv` lock) |
| `digest` | What needs you, by cause: the event streams folded into stuck, need, default, fyi, progress and done situations, as readable lines, a one-line strip (`--strip`), JSON or a followed stream of changes (`--follow`) |
| `dir [project]` | Print the root directory of a workspace project (default: the current one) |
| `doctor` | Check that all required dependencies are installed and the skill links are sound (`--fix` repairs them); also warns when the scheduled `workflow sweep` is not installed, its last pass is stale, or its plist is out of date, and when `alerts.notify` or `alerts.workflow` is unset so a stopped run would tell nobody, and names installed bundles with missing parts or an unfinished install |
| `event-log` | Show or compact the append-only event log of state changes and agent activity |
| `events` | Read or follow the event log and every agent's hook events as one stream |
| `fan-out` | Send one message to the main agent pane of every running workspace whose name matches (`--name-matches`, repeatable; none means all), queued until each agent is idle; skips your own pane and run-owned panes (`--include-runs`), `--dry-run` lists the targets, `--json` gives a row per workspace |
| `finish` | Verify a worktree is clean and pushed, then remove it (default: the current one; optionally opens a PR); `-f/--force` finishes anyway, removing changed or unpushed work with the worktree |
| `focus <project>` | Bring a project's iTerm window to the front, then run the global `focus.chain` steps after it (default: a bare focus — no extra steps; e.g. `config set focus.chain "focus + center + dim --opacity 0.5 --duration 3"` centers and dims; `--center` also centers, `--cycle` steps through windows) |
| `go` | Start a workflow with one argument: a ticket, pull request, issue or branch, or free text for a new branch (a sentence holding one pull request or issue link, or one uppercase ticket key or link, is read as that ref; a sentence holding one JIRA link and one pull request link names the branch `KEY-pr-M`; `go.branch_namer` config can pick names for other free text, falling back to the text itself; `--text` keeps it plain). Free text makes a new worktree workspace (`--here` runs it in the current one, or adds it to the plan of a run already going there; `--base` picks the starting point; `--project NAME` starts one in another project from any directory); a ref makes or reuses one, or runs in place for the current branch; `--[no-]headless` picks plain tmux or iTerm for this call; prints the workflow it chose and why |
| `goal` | Say where a workspace's goal is (stage, workflow step, agent turn, tool call) and what it waits for (`show`), or one line per goal (`list`) |
| `handoff` | Check context usage and hand off to a fresh conversation |
| `hooks` | Remove workspace's hooks from a coding agent's settings (`hooks uninstall`) |
| `inbox` | Keep a durable list of things that need a person: `add` (`--note REL` points an item at a note workspace-ui can open), `list`, `show`, `edit`, `done`, `dismiss`, `reopen` |
| `init` | Install tmuxinator templates and create workspace config directory (`--workflow-sources` lists workflow sources in the global config) |
| `instructions` | Print the instructions built from library packs (`binding`, `orchestrator`, `commits`, `review`, `notes`, `handoff`, `dev`, `implementation-plan`, `research`, `spine`, `promote`, `report`, `plan-review`) |
| `journey` | Another name for `spine` |
| `kill [key/url/branch]` | Kill a worktree project, remove its worktree and the branch `start` made (default: the current one; `--delete-remote` also deletes the merged remote branch); also closes its open inbox items and questions |
| `launch <projects...>` | Launch tmuxinator projects in iTerm2 windows, or headless in plain tmux; a workspace already running has its window brought to the front instead of being typed into, and already-open windows stay where they are unless `--arrange`; updates a stopped workspace's agent pane to the configured command first (with a backup) and installs the agent's session hooks before the agent pane starts |
| `layout` | Save/restore tmux pane layouts (auto-saved before resize) |
| `library` (`lib`) | Store named plays, prompts, recipes, agents and skills, globally or per project, beside the built-in packs (`list`, `show`, `info`, `add`, `update`, `remove`, `install`, `uninstall`, `installed`); with a REF, `install` copies a skill or agent into a checkout (`--user`, `--from`, `--force`), and REF-less it installs every entry a `library.sources` entry fetches into the global store (`--source N`, `--force`, `--dry-run`) |
| `list` | List active projects (`--all` for all available) |
| `list-projects` | Alias for `list --all` |
| `lock` | Acquire, release, inspect, or clear a shared repo-wide lock |
| `lookup <query>` | Find a workspace project by worktree path, branch, or project name |
| `next` | What to do next across workspaces: one block per workspace, items waiting on you first, each with its state, reason and the command for its next action (`--name`, `--project`, `--all`, `--json`) |
| `notes` | Print where a workspace's notes are kept (`notes dir`) |
| `parent` | Print the parent workspace of the current (or given) workspace |
| `pipeline` | Deprecated (use `workflow`): inspect and drive a project's agent pipeline |
| `plan` | Show and run a workspace's plan (`IMPLEMENTATION_PLAN.md`): `status`, `path`, `show`, `init`, `start`, `pause`, `delete` |
| `pr` | Open a pull request for a workspace's branch without finishing it (`pr create`), or list its review threads, reviews and failing checks (`pr feedback`) |
| `project` | Manage a repository's project defaults, one file per repository that seeds a new project's settings: `defaults` compares it with the project's settings, `defaults install` copies it in, `defaults export` writes the settings out as it; `add` and `start` install it when a project has no settings yet (`project.defaults_dir` config) |
| `projects` | Group workspaces by repository: main checkout plus worktrees (`list`, `list --git`, `show`, `members`, `stop`, `kill`) |
| `promote [branch]` | Move a main checkout's uncommitted changes and branch commits into a new worktree workspace, leaving the main checkout clean |
| `prune` | Remove worktree projects whose PR is closed or merged, closing their open inbox items and questions |
| `push` | Push a workspace's branch to origin (a `pr-N` checkout to its pull request's head, after checking it with gh), forcing with a lease only after a rebase; errors say whether a retry can help |
| `reactivate` | Reactivate Claude in a project's tmux pane |
| `rebase` | Rebase a workspace's branch onto the default branch (`--onto local\|update\|remote\|upstream`) |
| `relaunch` | Stop and relaunch all active workspace projects |
| `remove` | Forget a stopped project: delete its generated config and state (default: the current one; your files stay) |
| `rename` | Give a stopped worktree workspace a new branch, directory, name and session (`--dry-run` previews); a rename that stopped part way is finished by running it again |
| `repair` | Rebuild state from live iTerm windows |
| `report-run-status` | Internal: write run result for `--wait` (called by shell wrapper) |
| `resize` | Resize tmux panes for a running project |
| `restore` | Bring back agent panes after a reboot: recreate them and resume their sessions (default: the current one; `--all`; `--dry-run` shows the plan) |
| `review` | Show a workspace's finished work for review, or list workspaces that are ready |
| `run` | Send a shell command to a pane in a project's tmux session |
| `run-and-report` | Run a command as a subprocess, capture stdout/stderr/exit status |
| `session-event` | Forward one coding-agent hook event to a workspace's agent daemon |
| `sessions` | Show coding-agent sessions and sub-agents running in a project's panes |
| `set-command <project> <cmd> --pane N` | Set the shell command for a pane in a project config |
| `shell-init` | Print shell functions to load from your rc file: `wf` and `wfp` start a workflow in one command, plus tab completion for zsh and bash |
| `self-update` | After upgrading workspace, restart every agent daemon and re-install the library and workflow sources and installed bundles (a bundle whose commands changed waits for `--yes`), and write summary lines for finished runs that lack one (`workflow learn backfill`); keeps going past a failed step and reports each one (`--json` envelope, partial exit 3, failed exit 1) |
| `snapshot` | Print everything a UI polls (projects, panes, git, questions, locks, dev) as one JSON document |
| `skills` | Link the workspace skills into your coding agents (`install`, `--install-all`), or remove the links (`uninstall`) |
| `spine` | Read and set a workspace's stages (stage files in its notes directory): show, init, set status, tick a checklist, record a check verdict, start an agent on a stage |
| `start <key/url/branch>` | Create a git worktree and launch it (from JIRA key, PR/issue URL or `#n`, or branch); `--queue WORKFLOW` (repeatable), `--queue-input KEY=VALUE` (repeatable, shared across items) and `--enable-queue` queue work in the new workspace as it is made (items never take a ref, dedupe on `start-queue:<worktree path>:<id>`, and queue failures warn instead of failing the start); `--dry-run` reads the queue outcomes without writing, and the `--json` document carries them in its `queue` key |
| `status` | Show detailed state of tracked launcher sessions |
| `statusline` | Render Claude Code's status line (install as its statusLine command) |
| `step` | For the agent on a workflow step: report on it (`done`), see what it is (`status`), prove a test fails before the fix (`expect-fail`), or check that every requirement ID is covered (`check-ids`) |
| `stop` | Stop a workspace and its tmux session (default: the current one; `--all` for every active one), then close its iTerm window |
| `template` | Manage tmuxinator templates, the layout files new configs render from: list/show/path/variables/render/validate/diff them, `apply`/`adopt` them across workspaces (with backup and `--rollback-all-on-error`), `backup`/`backups list`/`backups prune`/`restore` them, and `new`/`edit`/`use`/`export`/`import` them |
| `ticket` | Look up a ticket the way `start` reads it (`show`), or list yours (`list`) |
| `tile` | Tile windows across the screen (`--all` for all projects) |
| `tmux` | Show a workspace's tmuxinator file as windows and panes |
| `ui` | Open a `workspace-ui://` link: the workspace view (`task`, also `plan`), a review, notes (or one note with `--path`) or the inbox; `ui status` shows which app would take one |
| `version` | Print the workspace version |
| `wait-until-content` | Block until a pane shows content, then exec a command |
| `whereis` | Print the workspace installation directory |
| `work` | Every piece of work in progress as one list of items: goals, runs and queued work (project queues included, with each item's position), each with its state, reason, tmux pane and next actions (`--since`, `--project`, `--json`) |
| `work-queue` | Keep a queue of workflow and `go` items per workspace that run one at a time (alias `wq`); a queue is off until `enable` (`--max-runs`, `--max-tokens` pause it at a limit before the next start), then the agent daemon advances it (`advance` does it by hand); `list --watch` and `active --watch` keep it on screen; `add --from FILE` or `--from-run RUN` queues a whole task list in an order that respects what each task needs; `--project` reaches a project-level queue whose items name their target workspace; an item added with `--on-fail continue` goes on past a failed run when the checkout is as the item found it; `add --needs ID[:merged]` holds an item until another has succeeded (or its commit reached the default branch) while ready items run past it, and `graph` draws what each needs; `add --worktree` (with `--base`) runs an item in its own worktree so a failed one can't leave work under the next; `hold`/`release` keep one item back without losing its place, `edit` changes an item that has not started, `kill` and `finish` refuse and `prune` skips a workspace with queued items unless `--force` |
| `workflow` | Run a workflow (ordered steps a definition may skip: a step whose `skip_when` matches is skipped past with its `skip_reason` recorded, and a step that fails the same way twice in a row stops the run for a person unless it sets `on_repeat: continue`; e.g. `rpiv`, `rpiv-auto-approve` where reviewer agents approve the plan and the run ends with a `code_review` step the engine runs, `pr-feedback` to triage and fix a pull request's review feedback, `investigate` to reproduce, diagnose and fix a failure, `explore` for read-only research that ends in a report note, `explore-to-queue` that turns that report into a task list and, once you approve it, adds it to a work queue, the experimental `bugfix` that reproduces before it fixes, or the experimental `deliver` that takes a task from goals to an open pull request unattended) in a workspace's agent pane: `show`, `run` (a `task` or `pr` left out is filled from the branch's pull request or name; `--file PATH` runs a definition file directly; verbs taking a run or workflow id default to the current resolved run and its definition), `start` (make a workspace from a ticket, a ref, a `--file` definition or a prompt and run in it; the ID may come from `workflows.default`; a `--prompt` naming exactly one ref starts that ref as its REF with the whole sentence kept as the prompt, a prompt naming two or more is refused with the start line that picks one, and inputs alone count as a start when the workflow is named by ID or `--file`, with the branch from the task input's slug or an explicit `--branch`; an `input_required` refusal now carries the exact `workspace workflow run` command that fills the missing input from the checkout's branch), `status`, `sweep`, `resume` (`--restart-step` restarts a step whose agent crashed); `list` prints bare run ids by default, `--table` for a three-column table, `recover` (bring going runs back after a reboot; finished runs are kept up to `workflows.archive.keep_runs`, their evidence up to `workflows.archive.keep_evidence`, and each leaves a permanent summary line), `cancel`, `approve`, `reject`; manage your own definitions (`validate`, which also checks a shared step library under `steps/` and every workflow that imports it, and warns about unmet `needs:` (skills, remotes, programs and files a definition declares, which `workflow start` and `go` also check before a run is stored), `add`, `update`, `edit` opens one in your editor, `remove`) and workflow sources (`install` fetches the `workflows.sources` definitions, `list` tables id, source and description with each definition's resolved path, `uninstall` drops every source-installed one) and share steps between definitions with `import:`, and try them out (`render`, `check`, `simulate`, `graph` draws one as Mermaid, DOT or ASCII (bare `graph` draws the current run's, `--no-color` turns the run marks' coloring off), `graph --run ID --format line` says in one line where a run stands, and `graph --run ID --watch` redraws a run's steps until it finishes); read a run's history (`events`, which can follow a run until it finishes, `files`, `attempts`, `audit`, `trace` lays out its transitions with time spans, token totals and which agent or person acted) and compare runs (`stats`, `compare`, `insights` points out what to look at across them and counts resumes by who made them), and `learn reflect` starts an agent that writes a reflection on a finished run; acts record whether an agent or a person ran them, and `cancel --reason TEXT` records why, which an agent must give; a step's `protect:` files (its approved outputs or committed tests) stop the run with `protected_changed` when a later step edits them, the shipped presets protect acceptance, requirements and tests-first files, and `resume --accept-guard` takes the edit; `on_fail` routes answer each failure code with its own goto, retry or stop (`retry: check` reruns a flaky check without an agent attempt), `before:` checks stop a step before it starts when a precondition fails, and a top-level `require:` applies a proof to every step |

## Options

| Option | Description |
|--------|-------------|
| `--version, -v` | Print version and exit |
| `-h, --help` | Show help message |
| `--debug` | Print detailed debug output to stderr |
| `--no-input` | Never wait for an answer: a prompt fails with code `confirmation_required` (same as `WORKSPACE_NO_INPUT=1`) |

### launch options

| Option | Description |
|--------|-------------|
| `--reattach` | Reattach to existing tmux sessions, preserving state |
| `--arrange` | Tile every window for this launch, already-open ones included, ignoring the window positions saved when they were stopped |
| `--prompt PROMPT` | Send an initial prompt to the coding agent in each project, once it is ready (up to 60s; `--prompt-timeout` adjusts) |
| `--play NAME[,NAME...]` | Point each project's agent at library plays before any `--prompt` text |
| `--pack NAME` | Also send a library pack's text with the first prompt (repeatable); `--no-packs` sends none |
| `--[no-]handoff` | Send (or never send) the handoff pack, whatever `handoff.auto` says |

### init options

| Option | Description |
|--------|-------------|
| `--dry-run` | Show what would be done without making changes |
| `-f, --force` | Overwrite existing templates even if they differ |
| `--install-hooks` / `--no-install-hooks` | Install agent session hooks without asking / skip that step |
| `--workflow-sources VALUE` | Add `workflows.sources` entries to the global config (repeatable) |

## Examples

```bash
# Launch multiple projects with window arrangement
workspace launch my-notes work-notes billing

# Re-arrange already-open windows too
workspace launch --arrange my-notes work-notes billing

# Launch with a Claude prompt
workspace launch my-project --prompt "Review the latest changes"

# Start from various sources
workspace start PROJ-123                                    # JIRA issue key
workspace start https://mycompany.atlassian.net/.../123     # JIRA URL
workspace start https://github.com/owner/repo/pull/471      # GitHub PR URL
workspace start user/PROJ-123                                # Branch name

# Stop the workspace you're in, or every active one
workspace stop
workspace stop --all

# Add current directory as a project
workspace add .

# Kill a worktree project and delete the branch start made
workspace kill myproject.worktree-PROJ-123
workspace kill --delete-remote    # also delete its merged remote branch

# See where a goal is and what it waits for
workspace goal show
workspace goal list

# Rebase onto the default branch and push
workspace rebase --onto remote
workspace push

# Tile windows for a project
workspace tile my-project

# Resize tmux panes
workspace resize my-project

# After upgrading workspace, sync daemons and installed sources
workspace self-update

# Check active projects
workspace list
workspace list --all
workspace status

# Show current project
workspace current
```

## See Also

- [Source Repository](https://github.com/zdennis/workspace) - Original source code
- [homebrew-bin](../README.md) - Full list of available tools
