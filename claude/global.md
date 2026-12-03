# Shared instructions (from dotfiles)

Imported into `~/.claude/CLAUDE.md` on every machine by the dotfiles install script. Machine- or employer-specific instructions belong in `~/.claude/CLAUDE.md` itself, not here.

## Journals

Notes live in a central git repo (location: see the `/journal` skill). At the start of a session, decide whether it is a journal session: longer-running work on a topic (research, a dig, a multi-step build) is. If unsure, ask me. For a journal session, agree a short slug with me, name the session after it, and keep its journal with the `/journal` skill: write as you go, not only at the end, and commit after every write.

A session without a journal of its own logs to the misc journal if the test in the `/journal` skill says so. Subagents you spawn follow the same rule; tell them so in their brief.

To find out what other sessions did, grep the journals in the notes repo. Never add a remote to the notes repo.
