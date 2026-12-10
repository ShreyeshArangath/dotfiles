---
name: task-cleanup
description: Close out a completed Herdr task by cleaning its build outputs and temporary artifacts, removing its feature worktree, and closing its exact tab. Use when the user asks for a Herdr task closeout.
---

# Close out a Herdr task

An explicit full closeout request covers the verified task's disposable resources, worktree, and Herdr tab. A narrower request such as “close this pane” or “clean the build” covers only that step.

Read the `herdr` skill and the removal instructions in `worktree-manager`. Resolve the exact session, tab, pane working directories, registered worktree, and branch. Check for other users of that worktree across tabs and for running builds or servers. Work from a retained directory.

1. **Verify the PR is merged.** Before changing anything, find the task's PR by its head repository and feature branch. Check GitHub for the `MERGED` state and confirm the base matches the intended target. Verify the branch's work is retained, including any commits added after the reviewed PR head. If the PR is open, closed without a merge, or cannot be verified, hold the full closeout and report the exact state. Follow an explicit request to remove an open PR's checkout only after verifying the work is safely published.
2. **Clean the build outputs.** Stop task-owned local builds and dev servers that still use those outputs. Resolve the actual build locations, including custom Cargo target directories outside the worktree. Use the project's scoped clean command or remove only verified generated paths. Keep shared targets, caches, and dependency stores.
3. **Clean task artifacts.** Remove disposable scratch files, test outputs, and local resources you can attribute to this task. Use exact paths or resource IDs. Keep deliverables, review evidence, recovery files, shared infrastructure, and files of unknown ownership. Preserve installed links before removing any checkout they point into. Avoid repository-wide cleans and system-wide Docker or cache pruning.
4. **Remove the worktree.** Check for tracked, staged, untracked, and ignored content. If meaningful local work, unpublished commits, or another active user remains, stop removal and report the specific blocker. Use ordinary `git worktree remove` on the verified feature path. Confirm Git unregistered it and the directory is gone. Retain branch refs. Update and verify the existing Notion feature record and hub where required. Update Linear when requested or required by the repo.
5. **Close the Herdr tab last.** Verify the exact tab ID and its panes against the applicable session. Close only that tab after verifying the cleanup and confirming every pane belongs to the finished task. Send the cleanup result before closing your own tab. Use a permitted controller outside the target tab to verify it disappeared when available. If the close cannot be verified, report the last observed state.

Report what was removed, what was preserved, and any blocker that left the worktree or tab open. If interrupted, recheck live state and resume at the first incomplete step.
