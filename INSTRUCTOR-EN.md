# Instructor Setup Guide

**English** | [한국어](INSTRUCTOR-KR.md)

This setup lets students upload directly to this repository while changing **only their own Student ID folder `students/<student-id>/`**.
The 17 Student ID folders already exist, and **you do not need to collect or register students' GitHub IDs in advance.**

## How it works, and its limits

GitHub has **no per-folder push permissions** (such as "user A may push only to folder A"). So three things are combined:

1. Students are invited as **collaborators (write access)**, so they can upload on the web or with `git push`.
2. **Student ID ↔ GitHub account roster** [.github/roster.csv](.github/roster.csv). The GitHub account column starts empty.
3. **Folder Guard** ([.github/workflows/folder-guard.yml](.github/workflows/folder-guard.yml)) runs on GitHub Actions right after each push:
   - When an **unregistered account** first uploads to **one** Student ID folder that is still unclaimed, it **registers that account to that Student ID** and records it in `roster.csv`.
   - A **registered account** may change only its own Student ID folder. Changes elsewhere get **an automatic revert commit** and a failure e-mail.
   - Uploading to a folder already registered to another account, or touching several Student ID folders on a first upload, is fully reverted.

So a push that touches another student's folder is not blocked; it is **undone right after the push (usually within 30 seconds)**. The pusher (`github.actor`) cannot be forged, and everything stays in the history.

- Pushes by the instructor (the repository owner) are not checked.
- The guard uses the script and the roster **as they were before the push**, so a student cannot change their permissions by editing the script or `roster.csv` (the edit is reverted).
- **Limit of automatic registration**: if a student uploads to **someone else's Student ID folder first** (by mistake or on purpose), that folder is registered to their account. Every registration commit (`Folder Guard: register @account to students/id/`) is in the history; fix problems as described in section 1.
- A student who **deletes or changes the workflow file itself (`.github/workflows/folder-guard.yml`)** may stop the guard from running for that push. Section 5's optional setting prevents this; even without it, the commit history and [Activity](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/activity) show who did it.

> The repository is **public**, so the folder names (Student IDs) and `roster.csv` are visible to anyone. Do not put real names in the repository.

---

## 1. Checking and fixing registrations

- [.github/roster.csv](.github/roster.csv) shows which account is registered to which Student ID. It fills in automatically as students make their first upload.
- Students who have not uploaded yet have an empty `github_id`.
- **If a registration is wrong** (for example, a student uploaded to someone else's folder first):
  1. In `roster.csv`, change that line's `github_id` to the correct account, or clear it. (If cleared, the next account to upload there first is registered.)
  2. Delete any wrongly uploaded files from that Student ID folder.
  3. Commit and push. Your own pushes are not checked, so the change takes effect immediately.

  ```bash
  git pull
  # edit .github/roster.csv
  git add .github/roster.csv
  git commit -m "Fix roster"
  git push
  ```

- If you prefer, you can collect GitHub IDs and **pre-fill** `roster.csv`. Pre-filled Student IDs are not auto-registered; only that account can use them.
- To add a student, create `students/<student-id>/` (copy an existing student's folder and clear it) and add a line `<student-id>,` to `roster.csv`.

## 2. Invite students as collaborators

**Settings → Collaborators → Add people** → enter the student's **GitHub username or the e-mail they signed up to GitHub with** → invite.

- Collaborators on a personal-account repository always get write access.
- Invitations **expire after 7 days**. Re-invite students who have not accepted from the same page.
- You do not need to note Student IDs when inviting. The Student ID link is made automatically on the student's first upload.

> If you have a list of usernames, you can invite them all with GitHub CLI. (One per line in `students.txt`; do not commit this file.)
>
> ```bash
> while read -r u; do
>   [ -n "$u" ] && gh api -X PUT "repos/cstpeace0191/Agentic_AI-Projects_2026_2/collaborators/$u" --silent && echo "invited $u"
> done < students.txt
> ```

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

   To see a student's on-time version: `git diff final-deadline main -- students/<student-id>`, or on the web `tree/final-deadline/students/<student-id>`.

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
