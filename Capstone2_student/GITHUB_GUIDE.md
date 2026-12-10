# How to publish your project on GitHub

The repository must be **public** and must have an **MIT** or **Apache 2.0** licence.
Suggested repository name: `freight-hold-assistant`.

> **Anyone can read a public repository.** Treat the project data as real personal data: never publish
> the exports, company files, emails, PDFs, scans, the Excel tracker, your token vault, search indexes built
> from them, or prompts, logs, outputs and screenshots that contain personal data. A privacy leak in your repository or video costs marks.

## 1. Set up your project folder

Keep your project in its own folder, outside the legacy system folder you were given:

```
freight-hold-assistant/
  README.md
  LICENSE
  .gitignore
  .env.example
  docs/          design, diagram, privacy note and DPIA, security, load and harness notes,
                 evaluation, cost, time saved
  src/           your source code
  prompts/       your prompts
  logs/          masked run log only
```

Leave the data out: your README says where to put the exported files so the prototype can run.

Create `.gitignore` **before** your first commit. Add every folder where your tool writes data:

```
.env
*.key
__pycache__/
.venv/
node_modules/
data/
exports/
company_files/
index/
vault/
*.eml
*.pdf
*.xlsx
*.db
logs/raw/
freight-forwarder-image.tar
```

Create `.env.example` with placeholder values only, listing the settings your solution uses:

```
# Copy this file to .env and fill in your own values.
LLM_API_KEY=your-api-key-here
LLM_MODEL=your-model-name
EMBEDDING_MODEL=your-embedding-model
TELEGRAM_BOT_TOKEN=your-bot-token
TELEGRAM_API_BASE=http://127.0.0.1:8082
SMTP_HOST=127.0.0.1
SMTP_PORT=1026
REVIEW_REMINDER_MINUTES=120
```

If you hand in a document as PDF, add it with `git add -f docs/yourfile.pdf` after checking it contains no
personal data.

## 2. Write the README

Copy this into `README.md` and fill in every section. Keep it short and factual.

````markdown
# <Project name>

<One sentence: what it does and for whom.>

- Author: <your name>

## Problem
Who asks "why is my container held?" or "why was I charged D&D?", how it is answered today, and what is slow.

## What it does
- Built and working: <list>
- Designed only: <list>

## Demo video
<paste the video link here, on its own line (see step 6)>

## Architecture
Diagram of the data flow: the sources, the privacy boundary, what the model receives, and what is new.
![Architecture](docs/architecture.png)

## How to run
1. Prerequisites: <versions>
2. Install: <commands>
3. Settings: copy `.env.example` to `.env` and fill in your own values.
4. Data: <which exported files and company files are needed and which folder to put them in>
5. Users: <how to create the first admin, then the operations and supervisor accounts; no default passwords>
6. Start: <command, and the address to open>

## Example
One question, the answer shown with its timeline and evidence (personal data masked).

## Roles
What the operations executive, supervisor and admin can each see and do.

## Procedures, cases and citations
How documents are indexed, and your comparison with keyword search.

## Privacy and PDPA
What is masked, what the AI never sees, any cross-border transfer, and your leak test result.
See [Privacy Design Note and DPIA](docs/privacy.md).

## Security, load and AI harness
Short summary with links to your notes in `docs/`.

## Time saved
| Step | Before (minutes) | After (minutes) |
| --- | --- | --- |
| ... | ... | ... |
| **Total** | ... | ... |

Time saved: ... minutes (... %). Assumptions: ...

## Cost estimate
Model, tokens per question, price with source and date, cost per question and per day.

## Evaluation
Test jobs, results, errors explained and what you changed.

## Assumptions, risks and limits
Include when the answer should not be trusted.

## Improvement plan
Your own discussion: weaknesses of your prototype, changes to the company's way of working, what comes
first, effort and cost, who has to change, and risks.

## AI assistance
Which AI coding assistants you used and for what. Do not give them the project data unless your privacy
note allows it.

## License
MIT (or Apache 2.0). See [LICENSE](LICENSE).
````

## 3. Commit your work

You need [Git](https://git-scm.com/downloads) and a [GitHub account](https://github.com/signup).
Your commit email is visible in a public repository; to hide yours, use the `noreply` address shown in
GitHub under **Settings > Emails**.

First time only:

```powershell
git config --global user.name "Your Name"
```

```powershell
git config --global user.email "your-github-noreply-address"
```

In your project folder:

```powershell
git init -b main
```

```powershell
git add .
```

Check the list of files. If `.env`, a key or any data file is in it, stop and fix `.gitignore`.

```powershell
git status
```

Search the files you are about to publish for secrets. Placeholders are fine; real values are not.

```powershell
git grep --cached -niE "api[_-]?key|password|secret|token|sk-"
```

Search them for the project's phone numbers, emails and identity numbers. This should find **nothing**.

```powershell
git grep --cached -nIE -e "-555[0-9]? ?[0-9]{4}|@[a-z0-9.-]+\.example|[0-9]{6}-00-[0-9]{4}"
```

This search does not find names or anything inside images, so check those by eye.

```powershell
git commit -m "Initial version"
```

## 4. Create the public repository and push

1. On GitHub, click **+** > **New repository**.
2. Enter the repository name and choose **Public**.
3. Do **not** add a README, `.gitignore` or licence here (the repository must start empty).
4. Click **Create repository**.

Then run, with your own username and repository name (sign in when the browser asks):

```powershell
git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
```

```powershell
git push -u origin main
```

## 5. Add the licence

Choose one:

- **MIT**: short and simple; others may use your code if they keep your copyright notice.
- **Apache 2.0**: similar, with an explicit patent grant; changed files must be marked as changed.

In your repository on GitHub:

1. Click **Add file** > **Create new file**.
2. Name it `LICENSE`.
3. Click **Choose a license template**, pick **MIT License** or **Apache License 2.0**, and fill in
   your name and the year if asked.
4. Click **Review and submit**, then **Commit changes**.

Bring the file into your local folder:

```powershell
git pull
```

For later changes, repeat the two searches in step 3 after `git add .`:

```powershell
git add .
```

```powershell
git commit -m "Describe the change"
```

```powershell
git push
```

## 6. Record and embed your demo video

Record a video of **up to 3 minutes** showing your prototype working, with your voice or captions.

Show a customer message in the simulator or your own bot, the drafted reply with its citations, a staff
approval, the sent reply, a reminder email, one staff chatbot question, how personal data is masked before
the model, and one hard case such as missing evidence or an unlinked sender.

**No personal data may appear on screen.** Show masked views, and keep the exports, raw documents, scans
and `.env` file closed.

**Record** (MP4 with H.264 plays in most browsers):

- Windows: press **Windows + Shift + R**, select the screen area, and save the recording.
- Mac: press **Shift + Command + 5** and choose a screen recording.

The file must be **under 10 MB** (the limit on a free GitHub plan). If it is larger, export it at a
lower resolution (for example 720p in Clipchamp) or make it shorter. Anyone with the video link can
watch it.

**Embed:**

1. In your repository, open **Issues** > **New issue**.
2. Drag the video file into the description box and wait for the upload to finish. A link starting
   with `https://github.com/user-attachments/` appears.
3. Copy that link. You do not need to submit the issue.
4. Edit `README.md` and paste the link on its own line under `## Demo video`, with a blank line above
   and below. Do not wrap it in brackets.
5. Commit the change, then run `git pull` in your local folder.
6. Open your repository while signed out and check that the video **plays inside the README**.

## 7. Check before you submit

- [ ] The link opens in a private browser window where you are not signed in.
- [ ] The README displays correctly, including the diagram.
- [ ] The demo video plays inside the README, is no longer than 3 minutes and shows no personal data.
- [ ] The licence shows on the repository page as MIT or Apache-2.0.
- [ ] `.env.example` is there; `.env`, keys and passwords are not.
- [ ] No data files, vault or unmasked logs are in the repository or its history.
- [ ] A fresh copy runs by following only your README.
- [ ] No bot token is in the repository or its history.
- [ ] You hand in `name_capstone2.txt` (your own name) with the correct repository link.

**If you published a key by mistake:** revoke it with the provider and create a new one immediately.
Deleting the file is not enough, because it stays in the Git history.

**If you published personal data by mistake:** make the repository private, delete it, and publish a clean
one without that history. Delete any affected video upload too, and report it, as your breach plan would
require.
