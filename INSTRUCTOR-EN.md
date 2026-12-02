# Instructor Setup Guide

**English** | [한국어](INSTRUCTOR-KR.md)

This setup lets students push directly to this repository while changing **only their own folder `students/<github-id>/`**.

## How it works, and its limits

GitHub has **no per-folder push permissions** (such as "user A may push only to folder A"). So two things are combined:

1. Students are invited as **collaborators (write access)**, so they can push directly.
2. **Folder Guard** ([.github/workflows/folder-guard.yml](.github/workflows/folder-guard.yml)) runs on GitHub Actions right after each push. It compares the pusher's ID (`github.actor`, which cannot be forged) with the changed paths, **adds a commit that reverts any change outside the pusher's folder**, and sends a failure e-mail.

So a push that touches another student's folder is not blocked; it is **undone right after the push (usually within 30 seconds)**. Everything stays in the history.

- Pushes by the instructor (the repository owner) are not checked.
- The guard runs the script **as it was before the push**, so a student cannot weaken the check by editing the script (the edit is reverted).
- However, a student who **deletes or changes the workflow file itself (`.github/workflows/folder-guard.yml`)** may stop the guard from running for that push. Section 5's optional setting prevents this; even without it, the commit history and [Activity](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/activity) show who did it.

---

## 1. Collect students' GitHub IDs

- Collect **student number ↔ GitHub ID** with a survey (Google Form, etc.) and **keep the mapping to yourself**.
- The repository is **public**, so do not put student numbers or real names in it. Student folders use the GitHub ID only.

## 2. Invite students as collaborators

### One at a time on the web

**Settings → Collaborators → Add people** → enter the GitHub ID → invite.
Collaborators on a personal-account repository always get write access.

### Many at once (GitHub CLI)

Put one GitHub ID per line in `students.txt` and run the following. (Requires [GitHub CLI](https://cli.github.com/) and `gh auth login`.)

```bash
# Git Bash / macOS / Linux
while read -r u; do
  [ -n "$u" ] && gh api -X PUT "repos/cstpeace0191/Agentic_AI-Projects_2026_2/collaborators/$u" --silent && echo "invited $u"
done < students.txt
```

```powershell
# Windows PowerShell
Get-Content students.txt | Where-Object { $_.Trim() } | ForEach-Object {
  gh api -X PUT "repos/cstpeace0191/Agentic_AI-Projects_2026_2/collaborators/$($_.Trim())" --silent
  "invited $_"
}
```

> Do not commit `students.txt` to this repository.

Invitations **expire after 7 days**. Re-invite students who have not accepted from **Settings → Collaborators**.

## 3. Protect the main branch (required)

Without blocking force pushes, a student could overwrite the history.

**Settings → Rules → Rulesets → New ruleset → New branch ruleset**

| Field | Value |
|---|---|
| Ruleset name | `protect-main` |
| Enforcement status | **Active** |
| Target branches | **Add target → Include default branch** |
| Rules | ✅ **Restrict deletions**, ✅ **Block force pushes** |

- **Do not enable "Require a pull request before merging".** It would block students' direct pushes.
- Leave the bypass list empty. (Folder Guard's revert commits are normal pushes and are not affected.)

## 4. Block other branches (recommended)

If a student creates a branch other than `main`, the guard does not check it.

**New branch ruleset**

| Field | Value |
|---|---|
| Ruleset name | `no-extra-branches` |
| Enforcement status | **Active** |
| Bypass list | **Add bypass → Repository admin** |
| Target branches | **Add target → Include all branches** |
| Rules | ✅ **Restrict creations**, ✅ **Restrict deletions** |

## 5. Protect the workflow files (optional, depends on your plan)

You can set this if **New push ruleset** appears under **Settings → Rules → Rulesets → New ruleset**.

| Field | Value |
|---|---|
| Ruleset name | `protect-github-folder` |
| Bypass list | **Repository admin** |
| Rules | ✅ **Restrict file paths** → `.github/**` |

If the option is not there, you can skip it: the guard also reverts changes to `.github/`, and the history records who made them.

## 6. Check the Actions settings

**Settings → Actions → General**

- **Actions permissions**: "Allow all actions and reusable workflows" (or allow GitHub-provided actions)
- The workflow file declares `permissions: contents: write`, so **Workflow permissions** can stay at the default.

After setup, the [Actions tab](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/actions) shows every **Folder Guard** run. Pushes that triggered a revert are marked ❌.

---

## 7. Reviewing and downloading submissions

- Web: <https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/tree/main/students>
- Download everything: `git clone https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2.git`
- Last push time per student:

  ```bash
  for d in students/*/; do
    printf '%-30s %s\n' "$d" "$(git log -1 --format='%ci  %an' -- "$d")"
  done
  ```

## 8. At the deadline

1. **Tag a snapshot at the deadline**, so you can see the on-time version even if things change later.

   ```bash
   git pull
   git tag final-deadline
   git push origin final-deadline
   ```

   To see a student's on-time version: `git diff final-deadline main -- students/<ID>`, or on the web `tree/final-deadline/students/<ID>`.

2. **Lock submissions**: New branch ruleset `freeze-main` → Target: default branch → ✅ **Restrict updates** → Bypass list: **Repository admin**.
   To reopen, set that ruleset's Enforcement to **Disabled**.

3. At the end of the term, remove students under **Settings → Collaborators**.

## 9. If a revert was wrong

To undo a revert commit made by the guard (`Folder Guard: restore files changed by @...`), revert it yourself. Your own pushes are not checked.

```bash
git pull
git revert <revert-commit-SHA>
git push
```
