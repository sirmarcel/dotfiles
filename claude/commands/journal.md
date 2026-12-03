Update this session's journal in the central notes repo.

## Project overrides

If the project root has `.claude/journal.md`, read it first and follow it. Its instructions override everything below (for example a project that keeps its own `journal/` folder).

## Location

The notes repo is `$NOTES_DIR` if set, otherwise the first of `~/notes`, `~/work/notes` that exists. Always use absolute paths.

Each session has its own journal file, one per day:

`YYYY/MM/journal-<slug>-MM-DD.md`

- `<slug>` is the session's name: short, lowercase, hyphenated, about the topic (`tmux-setup`, `paper-figures`). It is agreed with the user at the start of the session. If this session has no slug yet, propose one and confirm it before writing.
- Keep the slug when the session continues on another day; only the date changes. Start that day's file with a link to the previous one.
- Use the date the work happened. If the session sat idle and you are unsure which day that was, ask.
- Images and other attachments go in `YYYY/MM/includes/`, named `<slug>-<what-it-shows>.png`.

## Format

```markdown
# <slug>, YYYY-MM-DD

## Summary

- What was done or found, one line each
- ...

## First topic

What happened, what was decided, what came out.

## Second topic

...
```

## Rules

- **Summary on top**: short bullets of what was accomplished or investigated. Someone who reads only this should know the state of things.
- **One `##` section per topic below.** Headings must be unique within the file and say what the section is about, so that `file.md#heading` links work. No `***` separators.
- If today's file exists, extend it: add to the section that already covers the topic instead of opening a second one, and update the summary. Otherwise create the file.
- Readers are the user (in a markdown reader that renders math and images) and other agents. Use `$…$` and `$$…$$` for math, inline images with relative paths (`![what it shows](includes/<file>.png)`), and tables where they help. Standard markdown only.
- Keep it concise: a lab notebook, not a novel. Record what is needed to retrace the steps: commands, paths, job IDs, run numbers, commits, key numbers, and what did not work.
- For research and experiments the journal is the notebook of record. State what was being tested and why before the result; keep what you observed apart from what you conclude from it; give negative and inconclusive results the same care as positive ones. Every number, table and figure says where it came from (script, commit, config, run or job ID, data path), so it can be reproduced. Put the key plots inline.
- Write so the entry stands on its own. Another agent will read it with no access to this conversation.
- Link to other notes and journals with relative paths rather than copying their content.

## The misc journal

Sessions without a slug of their own (one-off tasks, small subagents) log to the shared `YYYY/MM/journal-misc-MM-DD.md` instead. It is a mixed bag by design: a trace of what happened, not a curated record. Anything worth keeping gets its own journal.

**Should you log at all?** Log if you can answer yes to at least one of these:

1. Did you change something that outlives this session **and leaves no record of its own**? Yes: config or files outside a git repo, installed software, a started or stopped job, changes left uncommitted, anything deleted. No: edits you committed with a clear message (git is the record), and scratch files nobody will look for.
2. Did you send something to someone or something else? (a message, an issue, a comment, a request that changes state somewhere)
3. Did you find out something that took real work and that someone would otherwise have to find out again? (a root cause, a measurement, the answer to a search across many files or sources)

If all three are no, do not log. Answering a question from what you already know, reading a file, or a quick lookup is not worth an entry. When you cannot decide, log: one line too many is cheaper than a missing trace.

- Append only, one short entry per piece of work: `## HH:MM <what this was about>`, then a few lines (what was asked, what was done, where the results are). No summary section.
- Append with the shell (`cat >> file <<'EOF'`), not by rewriting the file: other sessions are appending to it at the same time. Never edit or reorder existing entries.
- Commit as usual, with message `journal(misc): MM-DD`.

## Other journals

Other sessions, also on other machines, write their own journals to the same repo. Read them freely (`grep -r`, `ls YYYY/MM/`) to find out what was done elsewhere. **Do not edit anything in the notes repo other than your own journal (and appending to the misc journal) unless the user explicitly asks you to.** That covers other sessions' journals and every other note in the repo. If another note looks wrong or out of date, or you want to leave something for another session, write it in your own journal and tell the user.

## Version control

The notes repo is a plain git repo that is synced between the user's machines directly. Hard rules:

- **Commit right after every write.** Stage and commit only your own paths, so parallel sessions do not sweep up each other's half-written files:
  `git add <your file> <your includes>` then `git commit -m "journal(<slug>): MM-DD" -- <those paths>`
- If git reports a lock (`index.lock`), another session is committing. Wait a moment and retry; never delete the lock.
- Never add a remote, never push, never rewrite history. Syncing is the user's job.
- Do not commit other people's uncommitted changes, and do not `git add -A`.
