# Capstone 2: Why is my container held? (sea freight, Port Klang)

You are building an AI-assisted tool for **Selat Bestari Logistics Sdn Bhd**, a fictional freight forwarder and customs broker at Port Klang, Malaysia. It handles sea freight **imports and exports** (full and part containers).

> All companies, people, container numbers, phone numbers and IDs in this project are **fictional**. Any resemblance to real ones is a coincidence. HS codes are illustrative and must not be used for real classification.
> **Treat the data as if it were real personal data.** Your solution must meet the expectations of Malaysia's Personal Data Protection Act 2010 (PDPA, as amended in 2024) and the guidance from the PDP Commissioner.

## 1. Start the legacy system

You need Docker Desktop. The system comes as a ready-made image, `freight-forwarder-image.tar`; keep it in this folder.

On Windows, double-click `system_start.bat`. Or run:

```
docker load -i freight-forwarder-image.tar
docker compose up
```

Open http://localhost:8081. The old job system is **display only**. The test tools are at http://localhost:8082. Stop it with `docker compose down`.

**Rules of the scenario**
- You have **no direct database access**. The database port is not published, and you may not read the database from inside Docker either. Do not unpack the system image to read its data.
- You may use only what a real user could get: the screens, the exports, the documents in `exports/` and the company's own files in `company_files/`.
- Customs submission, permit status and email happen **outside** this system. That is why the answers are not in the database.

## 2. What you are given (`exports/`)

| What | Notes |
| --- | --- |
| `LEGACY_JOB_LIST.txt`, `LEGACY_CONTAINER_LIST.csv`, `LEGACY_CHARGES.csv` | Old-style reports: repeated page headers, subtotals, comma decimals, trailing minus, dd.mm.yyyy dates, mixed container number formats, cp1252 text |
| `SE16_PTYMST.txt`, `SE16_CUSREF.txt`, `SE16_PRMMST.txt` | Table downloads (tab separated, technical field names). The party master holds **personal data** |
| `Ops_Tracker.xlsx` | Operations team's Excel tracker with a free-text remarks column. Several sheets, different layouts, mixed English and Malay, blanks |
| `emails/` | About 570 emails (`.eml`, plain text): carrier, customs, customer, supplier and internal. Not all are about shipments |
| `documents/` | PDFs: bills of lading, invoices, packing lists, customs declaration copies (K1 import, K2 export), permits, delivery orders, notices. Some are text PDFs, some are **scanned images** of mixed quality, some are bundles of several documents, some are ID card copies |
| `REF_*.csv` | Carrier free time and tariffs, HS code and permit reference, terminals |

The company also keeps its own files, **outside** the job system, in `company_files/`:

| What | Notes |
| --- | --- |
| `procedures/` | The company's procedures, D&D tariff terms and policies as PDFs with numbered sections and pages. `PROCEDURE_REGISTER.csv` lists versions; some documents are superseded |
| `closed_cases/` | 180 closed cases (PDF) from 2025 to May 2026, English and Malay mixed, some incomplete. `CASE_INDEX.csv` lists them. Some contain personal data |
| `telegram_contacts.csv` | Which Telegram chat id belongs to which customer, for the simulator. **Personal data** |
| `sample_messages.csv` | Example customer messages. You will also be tested with messages you have not seen |

### Test tools: Telegram simulator and test mailbox

They start with the system. Nothing leaves your computer.

| Tool | Address |
| --- | --- |
| Send messages as a customer, read your bot's replies, read captured email | http://localhost:8082 |
| Telegram Bot API (set this as your API base address) | `http://127.0.0.1:8082/bot<any-token>/` |
| SMTP server for your reminder emails (no login, no encryption) | `127.0.0.1` port `1026` |

The simulator supports `getMe`, `getUpdates`, `sendMessage`, `setWebhook`, `deleteWebhook` and
`getWebhookInfo`. Also create **your own Telegram bot** (with BotFather) and show it working with your own
account, using made-up data only. Make the API base address a setting so the same code runs against Telegram
or the simulator. In program settings use `127.0.0.1`, not `localhost`, which can be very slow here. If your system runs inside
Docker, use `host.docker.internal`.

The system keeps only **coded current status** (for example `HLD`, `QRY`). It does not store **why**. "Today" in this scenario is **20 November 2026**.

## 3. The business problem

Customers and sales staff keep asking:

- **Why is my container held, delayed or not shipped?**
- **Why was I charged demurrage and detention (D&D)? Whose fault is it?**

Customers send these questions as chat messages, and staff answer one by one, from memory of the procedures.
Today, an operations executive opens the job system, the customs portal, permit status, the shipping line emails, scanned documents and the Excel tracker, one by one. It is slow, and the answers are often wrong. Typical reasons include customs queries, permits, duty payment, document mismatches, delivery orders not released, vessel delay, port congestion, consignee or haulier problems; for exports, missed cut-off, K2 queries, permits, VGM, rolled cargo and empty container shortage. Free time (combined demurrage and detention) is in the reference files.

## 4. Your task: one system, two jobs

This is an **individual project**: there is no group work. You must be able to explain everything you
hand in, including parts written with AI help. You may use AI coding assistants.

Design and build **one AI-assisted system** on top of the legacy job system that does two things:

1. **Shipment retrieval:** find why a shipment is held or charged, with evidence.
2. **Procedures and case assistant:** use the company's procedures and closed cases to say what to do and
   how similar problems were handled.

An agent reads what customers send on Telegram and **proposes** a reply. A person decides. It must work
for **imports and exports** and protect personal data as Malaysian law expects.

### 4.1 Shipment answers

1. For a job, container, or B/L number, give the **most likely cause** of the hold or delay, a short **timeline**, and the **evidence** (which email, remark, document, field).
2. For a D&D question, show the **days over free time, the amount, and which days are due to which cause and party**. Do the arithmetic in code, not in the AI.
3. Read **text and scanned PDFs**. Flag **document mismatches** (consignee, weight, quantity) between B/L, invoice, packing list and declaration.
4. Say clearly when **evidence is missing or conflicting**. Do not invent reasons.

Your integration may use only the exports and documents (no database access). Clean the messy files with scripts where needed. Link records by job, B/L and container number.

### 4.2 Procedures and closed cases (RAG)

- Search the procedures and the closed cases by meaning, using retrieval-augmented generation.
- Every statement taken from them is cited with **document, section and page**, with a **link that opens
  the document at that page**.
- Use the **current** version of a procedure. Superseded versions are in the folder on purpose.
- Closed cases show how things were handled before. They are **not rules**, and never evidence of why the
  current shipment is held. Some are incomplete and some record bad practice.
- Mask personal data **before** text is embedded or indexed.
- Say "no matching procedure or case" when that is true.
- Compare your retrieval with a plain keyword search on your own test questions and report the result.

### 4.3 Customer messages: the agent drafts, a person approves

1. A customer sends a text on **Telegram**. The system creates a **ticket**.
2. The agent works out what is asked and which shipment it is about, then looks at the shipment evidence,
   the procedures and the closed cases.
3. If it finds support, it **proposes a reply** with its sources. If not, the ticket is marked for a
   **manual reply**, with the reason and no draft.
4. A staff member **approves, edits or rejects** the draft. **Nothing is sent to a customer without
   approval.** Record who approved, when, and what was changed.

Rules:
- Shipment details go only to a Telegram chat **linked to the customer that owns the shipment**. An admin
  links chats. An unlinked sender gets no details, not even whether a job exists.
- Customer messages are untrusted input. A message that tries to give the system instructions must not
  change what it does.

Suggested ticket statuses: New, Pending review, Manual reply needed, Approved, Sent, Rejected, Closed.

### 4.4 Roles and screens

Staff sign in. Each role has its own screens and authority, enforced **on the server**, not only by hiding
buttons.

| Role | Sees and does |
| --- | --- |
| **Operations executive** | Pending drafts and tickets; opens evidence and citations; approves, edits, rejects and replies |
| **Supervisor** | All tickets, including overdue ones; approves; reassigns; sees who approved what |
| **Admin** | Manages users and roles, links Telegram chats to customers, updates procedure documents; cannot approve replies |

You may add roles or permissions if you explain why.

### 4.5 Notifications

1. **In the system:** when staff sign in, and while they are working, they see how many drafted replies
   wait for their approval, and can open them.
2. **By email:** if a draft has waited **more than 2 hours**, email the reviewer and the supervisor. Make the
   time a setting (for example `REVIEW_REMINDER_MINUTES=120`) so it can be shown quickly, send one
   reminder per ticket rather than one every minute, and keep working after a restart.
   Do not put customer personal data in the email: link to the ticket.

### 4.6 Staff chatbot

A chat screen inside your system where staff can:
- ask about **procedures and closed cases**, with the citations and links of section 4.2;
- ask about **tickets** (status, who is handling it, what is overdue) within what their role may see.

The chatbot only reads. It does not approve or send anything.

## 5. Privacy and PDPA (required)

You may use a **cloud-hosted model**, but then you must explain and show how you handle the PDPA and data privacy rules. Hand in a short **Privacy Design Note** and build the controls it describes.

Your note and build must cover at least:
- **Personal data map:** where personal data appears in the exports, Excel, emails, text PDFs and scanned PDFs (including inside images).
- **Privacy gateway:** what is masked, removed or replaced before any model sees it, and how. Show it working on structured fields, free text, **OCR output and images** (signatures, ID card copies, handwriting).
- **What the AI must never see**, and how you prove that.
- **Data minimisation:** the AI gets only what it needs to answer.
- **Cross-border transfer:** if any data goes to a model hosted outside Malaysia, say what leaves, why it is allowed, and the safeguards (including a transfer impact assessment). The safest design is that no personal data leaves.
- **Re-identification:** how authorised staff see real names again without the AI seeing them.
- **Logs, retention and deletion;** access control; a short **breach response** plan; a short **data protection impact assessment (DPIA)**.
- **Human review** of AI outputs.
- **Telegram:** what customers may be sent, how a chat is verified, and the fact that Telegram is an overseas service.
- **Search index:** how personal data is kept out of your embeddings, index and chatbot answers.
- **Evidence:** a leak test that shows your prompts, logs and outputs contain no personal data.

This is a teaching exercise, not legal advice. Cite the sources you rely on (PDPA 2010 and 2024 amendments, PDPC guidelines, and so on) and check that they are current.

## 6. Also required

- **Security:** sign-in and role-based authority (section 4.4), secrets handling (including the bot token), protection against prompt injection from customer messages, emails and documents, safe file handling, audit log.
- **Load management:** many staff and customers at once; rate limits, queues or batching, caching, timeouts, retries, graceful degradation. A message must never be lost or answered twice.
- **AI harness:** prompts, tool calls, retrieval, guardrails, retries and fallbacks, structured outputs, tracing, versioning.
- **Evaluation report:** your own test set, measures and results (accuracy of cause, evidence, D&D amounts, mismatch detection, correct citations, drafts versus manual hand-over, privacy leaks, hallucinations), error analysis and what you changed.
- **Cost estimation per run:** for your chosen model(s): tokens in and out, price, cost per question and per customer message (including embeddings), per day at expected volume, and how you reduce it.

## 7. Your improvement plan

Include your own discussion of how this project should be improved. Consider:

- **Your prototype:** what is weak or missing, and what would you do next?
- **The company's way of working:** your tool can only work with what staff, carriers and customers write
  down. What could change so that causes are recorded properly in the first place, with less personal data?
- **Plan:** what comes first and why, the likely effort and cost, who has to change, and the risks.

This is your own view, so there is no single correct answer. **Discuss it in your README; do not build it.**

## 8. Time saved

Estimate how long it takes to answer one "why is my container held?" or D&D question before your solution
is implemented and after it, and how much time is saved. Break the work into steps, give the minutes for
each step and state your assumptions. Include the time staff spend reviewing the answer, and measure the
"after" time on your prototype.

| Step | Before implementation (minutes) | After implementation (minutes) |
| --- | --- | --- |
| ... | ... | ... |
| **Total** | ... | ... |

Time saved: ... minutes (... %)

## 9. What to hand in

1. Source code and instructions to run it.
2. Design document: users, flow, architecture diagram, why AI versus plain code, what is automated and what is human.
3. Privacy Design Note and DPIA.
4. Security, load, harness notes.
5. Evaluation report and cost estimate.
6. Your time-saved estimate and improvement plan.
7. A short video (up to 3 minutes) showing a customer message, the drafted reply with its citations, approval, the sent reply, a reminder email and the staff chatbot, embedded in your repository's README.
8. A live demo on questions you did not tune on.

## 10. How you are graded

Read [GRADING_CRITERIA_STUDENT.md](GRADING_CRITERIA_STUDENT.md) before you start. The marks are out of
100; privacy and PDPA is 16 of them, and the procedures, tickets and chatbot features are 19.

## 11. Submit through GitHub

Put your project in a **public** repository (suggested name `freight-hold-assistant`) with an **MIT** or
**Apache 2.0** licence.

**Hand in a text file, `name_capstone2.txt`**, where `name` is your own name (for example
`siti_aminah_capstone2.txt`), with your name and the link to your repository:

```
Name: <your full name>
Capstone 2 repository: https://github.com/<your-username>/freight-hold-assistant
```

Follow [GITHUB_GUIDE.md](GITHUB_GUIDE.md) for how to publish and what to put in your README.

The repository should contain:

- a `README.md` with your name, the problem, how to run the prototype, your assumptions, risks and improvement plan
- a `LICENSE` file (MIT or Apache 2.0)
- the demo video, embedded in the `README.md` so it plays on the repository page
- your documents (design, diagram, privacy note and DPIA, notes, evaluation, cost, time saved)
- your source code, your prompts and a **masked** run log
- a `.env.example` file that shows users which keys and settings they need

**Never publish the project data or personal data:** no exports, company files, emails, PDFs, scans, Excel
tracker, token vault, indexes or vector stores built from them, or unmasked prompts, logs, outputs or
screenshots. Do not commit API keys, bot tokens, passwords or `.env` files.

Do not guess legal or business rules silently; write your assumptions down.
