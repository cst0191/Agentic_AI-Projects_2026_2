# How to Upload (Students)

**English** | [한국어](업로드방법-KR.md)

> **In short**
> - Your folder is **`students/<your-student-id>/`**. Folders for all 17 Student IDs already exist.
> - You do not need to register. **The GitHub account that first uploads to your Student ID folder automatically becomes its owner.**
> - After that, you can update your folder from that account as often as you like, and you cannot change other students' folders.

---

## 1. Setup (once)

1. Get a **GitHub account**. If you don't have one, sign up at <https://github.com/signup> (your school e-mail is recommended).
2. **Accept the collaborator invitation** from the instructor.
   - Click the link in the invitation e-mail, or while signed in open <https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/invitations> and click **Accept invitation**.
   - You cannot upload until you accept it.
3. ⚠️ **Make your first upload to your own Student ID folder only.**
   Your first upload is your registration. If you upload to someone else's folder first, that folder is linked to your account and its real owner cannot upload. If this happens, tell the instructor right away.

There are two ways to upload. **Pick whichever is easier for you.**

| | Method A. Web browser | Method B. Git command line |
|---|---|---|
| You need | A browser | Git installed |
| Best for | A few files, or if Git is new to you | Many files, or frequent updates |
| Limits | 100 files per upload, 25MB per file | 50MB per file (this repository's rule) |

---

## 2. Method A: Upload in the web browser

1. While signed in to GitHub, open your folder (replace `<student-id>` with your Student ID):

   `https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/tree/main/students/<student-id>`

2. Go to where the files belong: click `src` for source code, or `presentation` for slides.
3. Click **Add file → Upload files** at the top right.
4. **Drag and drop** files or folders onto the page. Dropping a folder keeps its subfolder structure.
   - **Leave out `.git`, `venv`, `.venv`, `node_modules` and `.env`** from your original project folder.
5. In the **Commit changes** box, type a message (for example `1002588004: upload slides`),
   keep **Commit directly to the `main` branch** selected, and click **Commit changes**.
6. After about a minute, check the result ([section 6](#6-check-after-uploading)).

**Editing and deleting**
- Edit a file: open it, click the pencil (✏️ **Edit**) icon, make changes, then **Commit changes**.
- Replace a file with a new version: upload a file with the same name through **Upload files**; it overwrites the old one.
- Delete a file: open it, click **⋯ → Delete file** at the top right, then **Commit changes**.

---

## 3. Method B: Upload with Git

### 3-1. Install and set up Git (once)

1. Install Git from <https://git-scm.com/downloads> (on Windows, keep the default options).
   You need **2.27 or newer**. Check with `git --version`.
2. Set your name and e-mail:

   ```bash
   git config --global user.name  "Gildong Hong"
   git config --global user.email "your-github-email@example.com"
   git config --global pull.rebase true
   ```

### 3-2. First upload

Downloading every student's files would be large, so get **only your own folder** (sparse checkout).
Replace `<student-id>` below with your Student ID (for example `1002588004`).

```bash
# (1) Clone the repository without file contents (fast and small)
git clone --filter=blob:none --sparse https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2.git
cd Agentic_AI-Projects_2026_2

# (2) Check out only your Student ID folder
git sparse-checkout set students/<student-id>
```

(3) Copy **everything in your project folder** on your PC into `students/<student-id>/`. Put source code in `src/` and slides in `presentation/`. Drag and drop in File Explorer works too.

> ⚠️ **Do not copy** the hidden **`.git`** folder from your original project. If you do, your files will not actually be uploaded.

(4) Commit and push:

```bash
git add students/<student-id>
git commit -m "<student-id>: first upload"
git pull --rebase
git push
```

If a GitHub sign-in window opens on your first push, sign in with **the account that accepted the invitation**. (On Windows, Git Credential Manager handles this automatically.)

### 3-3. Updating

```bash
cd Agentic_AI-Projects_2026_2
git pull --rebase                 # get the latest state first
# ... edit files inside students/<student-id>/ ...
git add students/<student-id>
git commit -m "<student-id>: update"
git push
```

If `git push` is rejected with `rejected (fetch first)`, another student pushed in the meantime. Run `git pull --rebase`, then `git push` again. Everyone changes only their own folder, so there are no conflicts.

---

## 4. Your folder

```
students/<student-id>/
├── README-EN.md     ← project overview and how to run it (English)
├── README-KR.md     ← the same in Korean. Use either one; delete the one you don't use
├── src/             ← source code (include requirements.txt or package.json, and .env.example)
├── presentation/    ← slides as .pptx AND .pdf
├── docs/            ← documentation (.md): features, architecture, build, run, references
├── execution_files/ ← executables (build output)
└── others/          ← other files (archives, sample data, etc.)
```

- Slide file names: `<student-id>_final.pptx`, `<student-id>_final.pdf` (use `_proposal` or `_midterm` for earlier stages)
- Upload **both .pptx and .pdf**.
- For what goes in each folder and which documents to write in `docs/`, see [README-EN.md](README-EN.md#your-folder).
- The `.gitkeep` files only keep empty folders in Git. You may delete them or leave them.

---

## 5. Downloading other students' folders (optional)

**On the web**: open a Student ID folder at <https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/tree/main/students>, click a file, then click the download (**Download raw file**) button.

**With Git** (if you cloned with Method B):

```bash
# Add the folders you want (one or more)
git sparse-checkout add students/<other-student-id> students/<another-student-id>
git pull

# List the folders you currently check out
git sparse-checkout list

# Go back to only your own folder
git sparse-checkout set students/<student-id>
```

Folders you added stay up to date every time you run `git pull`. Treat other students' folders as **read-only**. If you change and upload them, the changes are reverted automatically.

---

## 6. Check after uploading

1. Open the [Actions tab](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/actions). Your upload (its commit message) is at the top.
2. ✅ means everything is fine. On your first upload, a commit `Folder Guard: register @<your-account> to students/<student-id>/` is added automatically shortly after. That confirms your registration.
3. ❌ means something went wrong. Click it, read the red error messages, and use the table below. You also get a failure e-mail.

| Situation | Result |
|---|---|
| Changes only inside your Student ID folder | ✅ Pass (registered automatically on your first upload) |
| Changes to another student's folder or root files | ❌ Only those changes are **reverted automatically** (changes in your folder are kept) |
| First upload to a folder already registered to another account | ❌ Everything is reverted → contact the instructor |
| First upload changes several Student ID folders | ❌ Everything is reverted → upload again to your folder only |
| `.env`, key files or API-key strings included | ❌ Marked as failed (delete it yourself and **revoke the key immediately**) |
| A file over 50MB, or a `.git` folder included | ❌ Marked as failed |

If you use Method B and something was reverted, run **`git pull --rebase`** before you continue.

---

## 7. Rules

- **Never upload API keys or passwords.** Read them from environment variables in your code, and list only the variable **names** in `.env.example`.
  If you upload one by mistake, deleting it does not remove it from history: **revoke the key immediately** and create a new one.
- Do not upload `venv/`, `.venv/`, `node_modules/`, model weights or large datasets. Put `requirements.txt` and download instructions in your README instead.
- Put demo videos on YouTube or Google Drive and link them in your README.
- Do not use `git push --force`. It is blocked.

---

## 8. Troubleshooting

| Symptom | Fix |
|---|---|
| No **Add file** button on the web / `403` or `Permission denied` on push | Make sure you accepted the collaborator invitation and are signed in with that account. |
| `is already registered to another GitHub account` | Another account uploaded to your Student ID folder first. Tell the instructor. |
| Your account was registered to the wrong Student ID folder | Tell the instructor, who will fix the registration. |
| `Authentication failed` | Sign in through the browser, or use a [Personal Access Token](https://github.com/settings/tokens) instead of your password. |
| `The following paths ... are outside your sparse-checkout definition` | Run `git sparse-checkout add students/<student-id>`, then `git add` again. |
| `rejected ... (fetch first)` | Run `git pull --rebase`, then `git push`. |
| Your files are missing on GitHub and the folder icon has an arrow | You copied a `.git` folder. Run `git rm --cached students/<student-id>/<folder>`, delete the `.git` inside that folder, then `git add`, `commit` and `push` again. |

Ask questions on the course board or in this repository's [Issues](https://github.com/cstpeace0191/Agentic_AI-Projects_2026_2/issues) tab.
