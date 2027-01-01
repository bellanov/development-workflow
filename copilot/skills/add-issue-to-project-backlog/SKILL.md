---
name: add-issue-to-project-backlog
description: Create a GitHub issue, add it to a project backlog, and assign it to the project's current iteration.
---

# Add an issue to a project backlog

Use this skill when the user asks to create a GitHub issue and place it in a
project backlog for the current iteration.

## Required inputs

Collect these values before making changes:

- Repository owner and name. Default to the current repository when unambiguous.
- Project owner and project number or exact project title.
- Issue title and Markdown body.

Optional inputs:

- Assignee, labels, and milestone.
- A different backlog status name if the project does not use `Backlog`.

## Workflow

1. Resolve the project title to its owner and project number. If multiple projects
   match, ask the user to choose one.
2. Inspect the project's fields and identify:
   - The status field and its `Backlog` option.
   - The iteration field and its active iteration.
3. Determine the current iteration from the iteration field configuration:
   - Select the active iteration whose `startDate` is the latest date not later
     than today's date.
   - Do not select a completed iteration.
   - If no active iteration covers today, ask the user which iteration to use.
4. Create the issue in the target repository with the supplied title, body, and
   optional metadata.
5. Add the created issue to the project.
6. Set the project item's status to `Backlog`.
7. Set the project item's iteration to the current iteration.
8. Re-read the project item and verify all of the following:
   - It references the newly created issue.
   - Its status is `Backlog`.
   - Its iteration is the selected current iteration.

## Safety and failure handling

- Never guess a project, field, option, or iteration ID. Resolve each identifier
  from GitHub before using it.
- If the project has no status field or no `Backlog` option, report the missing
  configuration instead of silently assigning another status.
- If issue creation succeeds but a project update fails, report the issue URL and
  the failed project operation explicitly.
- Do not modify unrelated project items or repository files.
- Preserve the user's exact issue title and body unless they request edits.

## Completion response

Report the issue URL, project name, backlog status, and iteration title. If any
step could not be completed, state exactly which step failed and what was created
before the failure.
