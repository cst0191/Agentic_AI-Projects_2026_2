# Agentic AI Term Project Submission Guide (Students)

**English** | [한국어](README-KR.md)

A **folder for each student, named by Student ID**, already exists in this repository. Put your term project's **source code** and **presentation slides (.pptx, .pdf)** in your folder and submit with `git push`. No pull request is needed.

- You can write only to your own folder `students/<your-student-id>/`.
- You can push again at any time before the deadline to **keep updating** your work.
- You can **download (pull) only the folders you choose** from other students.

---

## 1. Setup (once)

1. Create a **GitHub account** and send your **Student ID and GitHub ID** to the instructor.
   The instructor must link the two before you can push to your folder.
2. **Accept the collaborator invitation** from the instructor.
   - Click the link in the invitation e-mail, or open <https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/invitations> and click **Accept invitation**.
   - If you skip this step, `git push` fails with `403 Permission denied`.
3. **Install Git**: <https://git-scm.com/downloads> (on Windows the default options are fine).
   You need Git **2.27 or newer**. Check with `git --version`.
4. Set your name and e-mail in Git:

   ```bash
   git config --global user.name  "Gildong Hong"
   git config --global user.email "your-github-email@example.com"
   git config --global pull.rebase true
   ```

> The first time you push, a GitHub sign-in window opens. Sign in with your browser. (On Windows, Git Credential Manager handles this automatically.)
> Sign in with **the GitHub account you gave the instructor**. Pushes from any other account are reverted.

---

## 2. Your folder

Your Student ID folder already contains this structure:

```
students/<your-student-id>/
├── README-EN.md     ← project overview and how to run it (English)
├── README-KR.md     ← the same in Korean. Use either one; delete the one you don't use
├── src/             ← source code (include requirements.txt or package.json, and .env.example)
├── presentation/    ← slides as .pptx AND .pdf
└── docs/            ← report, architecture diagram, demo video link, etc. (optional)
```

- Slide file names: `<student-id>_final.pptx`, `<student-id>_final.pdf`
  (use `_proposal` or `_midterm` for earlier stages)
- Upload **both .pptx and .pdf**.
- The `.gitkeep` files only keep empty folders in Git. You may delete them or leave them.

---

## 3. First submission

Downloading every student's files would be large, so use **sparse checkout** to get only your folder.
Replace `<student-id>` below with your Student ID (for example `1002588004`).

```bash
# (1) Clone the repository without file contents (fast and small)
git clone --filter=blob:none --sparse https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2.git
cd Agentic_AI-Projects_2026_2

# (2) Check out only your own folder
git sparse-checkout set students/<student-id>
```

(3) Copy **everything in your project folder** on your PC into `students/<student-id>/`. Put source code in `src/` and slides in `presentation/`. Drag and drop in File Explorer works too.

> ⚠️ If your original project folder contains a hidden **`.git`** folder, **do not copy it.** If you do, your files will not be uploaded.

(4) Commit and push:

```bash
git add students/<student-id>
git commit -m "<student-id>: first submission"
git pull --rebase
git push
```

(5) Check that your files appear at `https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/tree/main/students/<student-id>`.
On the [Actions tab](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/actions), a ✅ next to your push means everything is fine.

---

## 4. Updating your submission

You can change and re-upload your work as many times as you like before the deadline.

```bash
cd Agentic_AI-Projects_2026_2
git pull --rebase                 # get the latest state first
# ... edit files inside students/<student-id>/ ...
git add students/<student-id>
git commit -m "<student-id>: update slides"
git push
```

If `git push` is rejected with `rejected (fetch first)` or `non-fast-forward`, another student pushed in the meantime. Run `git pull --rebase` again, then `git push`. Everyone edits only their own folder, so there are no conflicts.

---

## 5. Downloading other students' folders (optional)

```bash
# Add the folders you want (one or more)
git sparse-checkout add students/<other-student-id> students/<another-student-id>

# List the folders you currently check out
git sparse-checkout list

# Go back to only your own folder
git sparse-checkout set students/<student-id>
```

- The list of Student ID folders is at <https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/tree/main/students>.
- Folders you added stay up to date every time you run `git pull`.
- Treat other students' folders as **read-only**. If you change and push them, the changes are reverted automatically.

> To grab a single file, open it on the GitHub website and click the download (**Download raw file**) button.

---

## 6. Automatic check (Folder Guard)

GitHub Actions checks every push. It matches the GitHub account that pushed against the Student ID the instructor registered for it.

| Situation | Result |
|---|---|
| Changes only inside `students/<your-student-id>/` | ✅ Pass |
| Changes to another student's folder, root files, etc. | ❌ A commit that **reverts those changes** is added automatically, and you get a failure e-mail (changes in your own folder are kept) |
| Push from a GitHub account the instructor has not registered | ❌ All changes are reverted → send your Student ID and GitHub ID to the instructor |
| `.env`, key files or API-key strings included | ❌ Marked as failed (not deleted automatically: delete it yourself and **revoke the key immediately**) |
| A file larger than 50MB | ❌ Marked as failed |
| A `.git` folder copied along | ❌ Marked as failed (the files are not actually uploaded) |

If your changes were reverted, **run `git pull --rebase`** before you continue.
Every push records who pushed what.

---

## 7. Rules

- **Never upload API keys or passwords.** Read them from environment variables in your code, and list only the variable **names** in `.env.example`.
  If you upload one by mistake, deleting the commit does not remove it from history: **revoke the key immediately** and create a new one.
- Do not upload `venv/`, `.venv/`, `node_modules/`, model weights or large datasets. Put `requirements.txt` and download instructions in your README instead.
- Keep each file **under 50MB**. Put demo videos on YouTube or Google Drive and link them in your README.
- Do not use `git push --force`. It is blocked.

---

## 8. Troubleshooting

| Symptom | Fix |
|---|---|
| `remote: Permission to ... denied` / `403` | Make sure you accepted the collaborator invitation (section 1, step 2). |
| The push worked but shows ❌ with `is not registered` | The instructor has not registered your GitHub ID yet, or you pushed from a different account. Send your Student ID and GitHub ID to the instructor. |
| `Authentication failed` | Sign in through the browser, or use a [Personal Access Token](https://github.com/settings/tokens) instead of your password. |
| `The following paths ... are outside your sparse-checkout definition` | Run `git sparse-checkout add students/<student-id>`, then `git add` again. |
| `rejected ... (fetch first)` | Run `git pull --rebase`, then `git push`. |
| Your files are missing on GitHub and the folder icon has an arrow | You copied a `.git` folder. Run `git rm --cached students/<student-id>/<folder>`, delete the `.git` inside that folder, then `git add`, `commit` and `push` again. |
| Your change to another folder was reverted | Run `git pull --rebase` to get the revert commit, then work only in your own folder. |

---

## 9. Schedule

| Item | Deadline |
|---|---|
| Proposal | TBD |
| Midterm presentation | TBD |
| Final submission (code + slides) | TBD |

Ask questions on the course board or in this repository's [Issues](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/issues) tab.
