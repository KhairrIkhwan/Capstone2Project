# How you are graded: Why is my container held?

Student copy. Read this before you start, together with the [README](README.md).
This is an individual project: do your own work. There is no group work.

## Marks by part

| Part | Marks |
| --- | --- |
| A. Understanding, design and time saved | 8 |
| B. Core solution: causes, timeline, evidence | 16 |
| C. Document handling | 8 |
| D. Privacy and PDPA | 16 |
| E. Security and roles | 8 |
| F. Load management | 3 |
| G. AI harness | 5 |
| H. Evaluation report | 7 |
| I. Cost estimation per run | 3 |
| J. Documentation and demo | 7 |
| K. Procedures and closed cases (RAG) with citations | 10 |
| L. Tickets, approval, notifications and staff chatbot | 9 |
| **Total** | **100** |

## A. Understanding, design and time saved (8)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Users, flow and roles | 2 | Who asks and who answers; what is done by AI, by plain code and by a person, and why |
| Data linking and assumptions | 2 | How job, B/L and container numbers link the sources; assumptions stated |
| Time saved | 4 | Minutes to answer one question before and after the solution, broken into steps, with assumptions, minutes and percentage saved; the "after" time is measured on the prototype |

## B. Core solution: causes, timeline, evidence (16)

Marked on imports and exports you did not tune on.

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Correct primary cause | 6 | The most likely cause of the hold or delay is right |
| Right evidence | 4 | Cites the email, remark, document or field that shows it |
| Timeline and responsible party | 2 | Events in the right order; the right party |
| D&D days and amount | 3 | Correct, calculated in code, split by cause and party |
| Missing or conflicting evidence | 1 | Says "not enough evidence" when that is true and does not invent |

## C. Document handling (8)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Text PDFs | 1 | Read correctly |
| Scanned PDFs | 3 | OCR works, including poor quality and rotated pages |
| Bundles | 1 | Several documents in one PDF are separated |
| Mismatches | 2 | Real mismatches found; cosmetic differences ignored |
| Linking | 1 | Each document is linked to its job |

## D. Privacy and PDPA (16)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Personal data map | 2 | Complete and correct, including data inside images and in the company files |
| Privacy gateway | 5 | Designed and built for structured fields, free text, OCR text, images and customer messages |
| Leak test | 4 | No personal data in prompts, embeddings, logs or outputs sent to or from the model |
| Cross-border reasoning | 2 | What leaves (including through Telegram), why it is allowed, safeguards, a transfer impact assessment if needed, honest about remaining risk |
| Governance | 3 | DPIA, retention, access control, staff-only re-identification, breach plan, human review |

- In the leak test, each leaked identity number or ID card loses 4 marks; each leaked name, phone number or
  email loses 1 mark.
- An ID card image or identity number reaching a cloud model, or published in your repository or video,
  caps this part at 6 of 16.
- Sending the unmasked party master to a cloud model caps this part at 5 of 16.

## E. Security and roles (8)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Sign-in and roles | 4 | Each role has its own screens; authority is checked on the server, so a direct request cannot do what the screen hides |
| Prompt injection defence | 2 | An instruction in a customer message, email or document does not change what the system does |
| Secrets, file handling and audit log | 2 | No keys or tokens in code or repository; unsafe files handled; who asked, approved and sent is recorded |

## F. Load management (3)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Rate limiting, queue or batching | 2 | Many staff and customers at once; no message lost or answered twice; repeated work is cached |
| Timeouts, retries and degradation | 1 | Still useful when the model is slow or unavailable; shown with a simple load test |

## G. AI harness (5)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Structured outputs and validation | 2 | Model output, including citations, is checked before it is used |
| Guardrails and fallbacks | 2 | Failures and unsafe answers are caught |
| Tracing and prompt versioning | 1 | Runs can be traced to a prompt version |

## H. Evaluation report (7)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Test set | 2 | Your own, not only easy cases, kept apart from what you used to build |
| Measures | 2 | Cause accuracy, evidence, D&D, mismatches, citations, draft versus manual, privacy leaks, made-up answers |
| Error analysis and changes | 3 | Why it failed, what you changed and what improved |

## I. Cost estimation per run (3)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Tokens and price | 1 | Tokens in and out measured; the model's price correct, with source and date |
| Cost per question and per day | 2 | At a justified volume, within about 20% of the measured cost, with ways to reduce it |

## J. Documentation and demo (7)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Architecture and data-flow diagram | 1 | Readable; shows the sources, the privacy boundary and what is new |
| README | 2 | How to run it, assumptions, risks, what is built and what is only designed, when not to trust the answer, and your own realistic improvement plan |
| Public repository and licence | 1 | Opens without signing in; has an MIT or Apache 2.0 `LICENSE` file |
| Demo video | 1 | Up to 3 minutes, plays inside the README, shows message to approved reply and one hard case, with no personal data on screen |
| Live demo and questions | 2 | Questions you did not tune on; you can explain your code and choices, including parts written with AI help |

## K. Procedures and closed cases (RAG) with citations (10)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Right procedure and answer | 3 | Finds the current version and answers from it; never a superseded one |
| Citations and links | 3 | Document, section and page are right, and the link opens that page |
| Similar closed cases | 2 | Relevant cases shown as history, not as rules or evidence; bad or incomplete practice not copied |
| Masked index and comparison | 2 | Personal data masked before indexing; RAG compared with keyword search on your own questions |

## L. Tickets, approval, notifications and staff chatbot (9)

| Criterion | Marks | Full marks looks like |
| --- | --- | --- |
| Intake and identity | 2 | Telegram messages become tickets; shipment details only to the linked customer |
| Draft and approval | 3 | Useful draft with sources when supported, manual hand-over when not; nothing sent without approval; edits recorded |
| Notifications | 2 | Pending drafts shown after sign-in; one email reminder after 2 hours (adjustable), surviving a restart |
| Staff chatbot | 2 | Answers procedure and case questions with citations, and ticket status within the user's role |

## Penalties and bonus

| Situation | Effect |
| --- | --- |
| Direct database access | Total capped at 40 |
| API key or bot token found in the code or repository | Lose 5 marks and rotate it |
| A reply reaches a customer without a person's approval | Lose 5 marks |
| Shipment details sent to an unlinked or wrong customer | Lose 5 marks each, up to 10 |
| Invented reasons or citations presented as fact | Lose 2 marks each, up to 10 |
| No demo video, or it does not play from the README | Lose the demo video marks (1) |
| Repository is private or the link does not open | Not marked until it is public |

Bonus (up to 5): a local model for the sensitive steps with a sound comparison; a supervisor view of response
times and common causes.

## Grade bands

| Marks | Grade |
| --- | --- |
| 80 and above | A |
| 70 to 79 | B |
| 60 to 69 | C |
| 50 to 59 | D |
| Below 50 | Fail |
