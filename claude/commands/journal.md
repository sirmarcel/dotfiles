Update the project journal.

## Project overrides

If the project root has `.claude/journal.md`, read it first and follow it. Its instructions override everything below: where the journal lives, routing between several journals, format, and commit conventions.

## Location

`journal/YYYY-MM-DD.md` in the project root. Use today's date.
Always use an absolute path; the shell's working directory may have drifted into a subdirectory that has its own `journal/`.

## Format

```markdown
# YYYY-MM-DD

- Achievement or investigation item 1
- Achievement or investigation item 2
- ...

***

### Section title

Brief description of what happened, decisions made, results obtained.

### Another section

...
```

## Rules

- **Summary list at top**: concise bullet points of what was accomplished/investigated today
- **Sections below**: separated by `***`, each with an `### h3` header, giving brief details
- Keep it concise — this is a lab notebook, not a novel
- If a journal entry already exists for today, **append** new sections and add bullets to the summary list
- If no entry exists, create a new file
- Use the current date for the filename and h1 header
- Include job IDs, run numbers, and key metrics where relevant
- Try to make sure to store *relevant* results to retracte your steps
- When asked to journal in a session that has been idle for a while, you are typically expected to journal for the day the work occured, not the current one. Confirm with user if unsure. Do not worry if you cannot recall when the work was done.

## Version control

The journal is either part of the main project repo, or its own. After writing or updating an entry, stage and commit with message `journal: YYYY-MM-DD`. (This may all vary across projects -- follow existing conventions.)
