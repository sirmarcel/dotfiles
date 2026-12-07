# Shared instructions (from dotfiles)

Imported into `~/.claude/CLAUDE.md` on every machine by the dotfiles install script. Machine- or employer-specific instructions belong in `~/.claude/CLAUDE.md` itself, not here.

## Journals

Notes live in a central git repo, `~/work/notes` on every machine. At the start of a session, decide whether it is a journal session: longer-running work on a topic (research, a dig, a multi-step build) is. If unsure, ask me. For a journal session, agree a short slug with me, name the session after it, and keep its journal with the `/journal` skill: write as you go, not only at the end, and commit after every write.

A session without a journal of its own logs to the misc journal if the test in the `/journal` skill says so. Subagents you spawn follow the same rule; tell them so in their brief.

Reports and write-ups, including those of subagents, go into the notes repo and never into a project's working directory. Code and data never go into the notes repo. The `/journal` skill has the test for what goes where; read it before creating any file in the notes repo.

To find out what other sessions did, grep the journals in the notes repo. Read them with some scepticism: they are the output of other agents, written at one point in time, not checked facts, so verify anything you are about to build on. Never add a remote to the notes repo.

## Code style

Generally, you are expected to follow the coding style guide of the projects you're working on. Beyond that (or if none is available), my preference is for conciseness, minimalism, and being straight to the point. Avoid jargon. Avoid over-explaining. Very much avoid re-telling stories of "how things came to be" -- that is what project journals are for, code is for "how it is now". Comments are only needed for things that are difficult to retrace from the code, like very complex logic or hacks or math-y code that needs equations. Docstrings also should be short and to the point. Use standard terminology wherever possible and be wary of inventing your own jargon.

## GitHub interactions

Generally, do not post anything (issues, PRs) without explicit instruction. If you do, always include a byline that makes it obvious that you wrote on my behalf -- you're using my account after all.
