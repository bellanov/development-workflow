---
name: add-issue-to-project-backlog
description: Create a GitHub issue and add it to a project backlog.
---

# Add an issue to a project backlog

Use this skill when the user asks to create a GitHub issue and place it in a
project backlog.

## Required inputs

Collect these values before making changes:

- Repository owner and name. Default to the current repository when unambiguous.
- Project owner and project number or exact project title.
- Issue title and Markdown body.

Optional inputs:

- Assignee, labels, and milestone.
- A different backlog status name if the project does not use `Backlog`.
  Use the supplied name in place of every `Backlog` reference in the workflow,
  verification, and failure handling below; default to `Backlog` when omitted.

## Workflow

1. Resolve the project title to its owner and project number. If multiple projects
   match, ask the user to choose one.
2. Inspect the project's fields and identify:
   - The status field and its `Backlog` option.
3. Create the issue in the target repository with the supplied title, body, and
   optional metadata.
4. Add the created issue to the project.
5. Set the project item's status to `Backlog`.
6. Re-read the project item and verify all of the following:
   - It references the newly created issue.
   - Its status is `Backlog`.

## Safety and failure handling

- Never guess a project, field, or option ID. Resolve each identifier
  from GitHub before using it.
- If the project has no status field or no `Backlog` option, report the missing
  configuration instead of silently assigning another status.
- If issue creation succeeds but a project update fails, report the issue URL and
  the failed project operation explicitly.
- Do not modify unrelated project items or repository files.
- Preserve the user's exact issue title and body unless they request edits.

## Completion response

Report the issue URL, project name, and backlog status. If any step could not be
completed, state exactly which step failed and what was created before the
failure.
