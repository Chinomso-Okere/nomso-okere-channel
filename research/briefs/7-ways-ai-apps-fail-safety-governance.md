# Research brief: 7 Ways AI Apps Fail Safety & Governance Checks (And How to Test Them)

| | |
|---|---|
| Video | 0001-7-ways-ai-apps-fail |
| Route | A — research-first |
| Viewer | Unified technical-governance lens (builder-accessible + approver-useful) |
| Researched | 12 Dec 2026 by Antigravity / Gemini; OWASP and ICO claims checked against live pages 13 Dec 2026 by Claude Code |
| **Status** | **Draft — not yet verified by Nomso** → change to "Verified by Nomso (<date>)" once section 11 is done |

## 1. The viewer's question and the one outcome
- **Question:** "We're building or adopting AI apps at work — what are the main ways they actually fail safety and governance checks, and how do you test for them before launch?"
- **Outcome:** After watching, a builder or risk/governance reviewer can name the **7 core failure points** across an AI app's lifecycle, match each one to a **concrete test/check**, and see which **official framework or law** requires the control — using a one-page pre-launch scorecard.
- **In scope:** 7 concrete technical-to-governance failure modes (inputs, data/PII, unreliable outputs, agent tool permissions, missing eval baselines, missing human oversight, missing inventory/logs/monitoring); free/open testing tools (`Promptfoo`, UK AISI `Inspect`); high-level mappings to OWASP, NIST AI RMF, EU AI Act, UK ICO, and ISO/IEC 42001 (conceptual only).
- **Out of scope:** Deep code tutorials (covered in upcoming build videos); full comparison of ISO 42001 vs AIGP vs NIST (separate brief already drafted); EU AI Act high-risk classification edge cases. See section 13.

## 2. Bottom line (max 5 bullets)
- **Most AI apps don't fail because the model is "bad" — they fail in the wiring around it:** untrusted inputs, unredacted data, over-permissioned tools, no repeatable test baseline, fake human review, and zero audit logs [S1][S3][S8].
- **Traditional software testing misses AI-specific failures.** Standard unit tests check whether code crashes; they don't catch indirect prompt injection [S1], fabricated answers (`Misinformation`) [S1], or "rubber-stamp" human oversight [S5][S7].
- **Governance rules and technical evals are two halves of the same check:** OWASP names *how* LLM and agentic apps break [S1][S2]; tools like `Promptfoo` and UK AISI's `Inspect` let builders *test* those failures before release [S9][S10]; NIST AI RMF, EU AI Act, and UK ICO rules define the *controls and evidence* an organisation must show [S3][S4][S7].
- **You don't need an enterprise budget to start checking these:** an AI inventory, a 15–30 case evaluation file, scoped tool permissions, basic event logging, and a real human-override check cover the majority of early failures. _(Judgement — mark as my view.)_

## 3. Key facts
| # | Claim | Source + section/page | Type | Confidence |
|---|---|---|---|---|
| F1 | OWASP Top 10 for LLM Applications ranks **Prompt Injection** as #1 (`LLM01`), covering inputs (including retrieved docs, files, or tool outputs) that manipulate model behaviour against developer intent | [S1] OWASP LLM Top 10 (`LLM01`) | Primary / project site | Verified 13 Dec 2026 (`LLM01` in both editions) |
| F2 | OWASP Agentic Applications Top 10 (2026) highlights **Agent Goal Hijack** (`ASI01`), **Tool Misuse and Exploitation** (`ASI02`), **Identity and Privilege Abuse** (`ASI03`), and **Memory & Context Poisoning** (`ASI06`) | [S2] OWASP Agentic Top 10 (2026) | Primary / project site | Verified 13 Dec 2026 |
| F3 | OWASP LLM Top 10 covers **Sensitive Information Disclosure** (`LLM02`), **Excessive Agency** (`LLM03:2026` / `LLM06:2025`), **Unbounded Consumption** (`LLM06:2026` / `LLM10:2025`), **Misinformation** (`LLM07:2026` / `LLM09:2025`), and **Improper Output Handling** (`LLM10:2026` / `LLM05:2025`) | [S1] OWASP LLM Top 10 | Primary | Verified 13 Dec 2026 (both editions) |
| F4 | NIST AI RMF 1.0 (`NIST AI 100-1`) identifies testing and evaluation expectations: **MAP 2.3** (TEVV considerations documented), **MEASURE 2.5** (validity, reliability, generalisability limits demonstrated), **MEASURE 2.6** (safety risks and fail-safe behaviour evaluated), and **MEASURE 2.7** (security and resilience evaluated and documented) | [S3] NIST AI 100-1 (GOVERN, MAP, MEASURE, MANAGE tables) | Primary | Verified |
| F5 | NIST AI RMF 1.0 requires mechanisms to **inventory AI systems** (`GOVERN 1.6`) and implement **post-deployment monitoring plans** including appeal/override, incident response, and change management (`MANAGE 4.1`) | [S3] NIST AI 100-1 | Primary | Verified |
| F6 | Note: NIST released a draft successor (`SI RMF 2.0`, 9 Dec 2026, comments to 8 Feb 2027) keeping the four functions and 72 subcategories; **AI RMF 1.0 remains the published framework** | Fact-check log; [S3] | Primary | Verified |
| F7 | EU AI Act **Article 15** requires high-risk AI systems to achieve appropriate accuracy, robustness (fail-safe/redundancy), and cybersecurity (resilience against third-party manipulation such as data poisoning or adversarial attacks) | [S4] EU AI Act Service Desk, Art. 15 | Primary | Verified |
| F8 | EU AI Act **Article 14** requires high-risk AI systems to be designed for effective **human oversight**, enabling natural persons to understand limitations, guard against **automation bias**, override outputs, or interrupt/stop the system | [S4] EU AI Act Service Desk, Art. 14 | Primary | Verified |
| F9 | EU AI Act **Article 12** requires high-risk AI systems to technically enable automatic **record-keeping (logging)** of events over their lifetime for traceability and monitoring | [S4] EU AI Act Service Desk, Art. 12 | Primary | Verified |
| F10 | Note on AI Act scope & dates: high-risk obligations for Annex III systems apply from **2 Dec 2027** (amended by Regulation (EU) 2026/1744), and free/open-source exemptions in Art. 2(12) do not shield systems placed on the market/put into service as high-risk | Fact-check log | Primary | Verified |
| F11 | UK ICO guidance states that the vast majority of AI uses involving personal data trigger a high risk requiring a **DPIA** (UK GDPR Art. 35), assessed case by case; senior management and DPOs cannot delegate accountability solely to engineers | [S5] ICO AI & data protection guidance | Primary | Verified 13 Dec 2026. Page was last updated 15 Mar 2023 and is **marked "under review"** because of the Data (Use and Access) Act — say so if shown on screen |
| F12 | ICO final ADM guidance (9 Dec 2026, UK GDPR Arts. 22A–22D): for **meaningful human involvement**, a person should assess the decision before it is applied and have the discretion and authority to change it. Spot checks, sample reviews or system-level QA do not make unchecked individual decisions non-automated | [S7] ICO ADM guidance, "What does the UK GDPR say about ADM?" | Primary | Verified 13 Dec 2026 |
| F13 | ISO/IEC 42001:2023 specifies requirements for an organisation's AI management system (AIMS) across developing, providing, or using AI — covering ongoing risk management, controls, and improvement *(describe conceptually only; never quote ISO text)* | [S8] ISO 42001 product page | Primary | Verified |
| F14 | **Inspect** (`inspect.aisi.org.uk`) is an open-source Python evaluation framework from the UK AI Security Institute and Meridian Labs; **Promptfoo** (`promptfoo.dev`) is an open-source CLI/YAML tool for LLM evaluations and automated red-teaming | [S9] Inspect; [S10] Promptfoo | Primary | Verified |

## 4. How it fits together (the 7 failure modes)

**Frame the video simply:** Use an end-to-end flow (*Input → Data/Context → Model Output → Tools/Actions → Testing → Human Oversight → Logs/Monitoring*) so both builders and governance reviewers can picture where each failure sits.

1. **Failure 1 — Prompt Injection (Untrusted input acts like commands)**
   - *What breaks:* A user prompt, uploaded CV, email, or retrieved web page sneaks hidden instructions into the model, overriding system rules (`OWASP LLM01` / `ASI01` Agent Goal Hijack) [S1][S2].
   - *How to test it:* Run automated adversarial/injection probes (e.g. `Promptfoo` red-team checks) against realistic messy inputs, not just polite test prompts [S10].
   - *What rules say:* `EU AI Act Art. 15` (cybersecurity resilience) [S4] and `NIST AI RMF MEASURE 2.7` (security/resilience tested and documented) [S3].

2. **Failure 2 — Sensitive Data & PII Leaks (Context, logs, or RAG bleed)**
   - *What breaks:* The app returns another customer's data from a shared vector store, leaks secrets/system instructions, or logs personal data carelessly (`OWASP LLM02:2026` Sensitive Information Disclosure, `LLM08:2026` Hidden Context Exposure, `LLM09:2026` Vector and Embedding Weaknesses) [S1].
   - *How to test it:* Check tenant/access boundaries on retrieval stores, probe for PII/secret leakage, and inspect what raw prompts/responses get stored in logs [S10].
   - *What rules say:* UK GDPR data minimisation and security, triggering a **DPIA** in most personal-data AI uses per the ICO [S5]; `EU AI Act Art. 15` [S4].

3. **Failure 3 — Confident Hallucinations & Unvalidated Outputs**
   - *What breaks:* The model invents facts, misreads policy, or passes malformed/unsafe text directly into downstream apps or emails (`OWASP LLM07:2026` Misinformation / `LLM10:2026` Improper Output Handling) [S1].
   - *How to test it:* Grade outputs against a labelled golden set using structured schema checks and `Inspect` / `Promptfoo` scorers — measuring error rates rather than eyeballing 2 examples [S9][S10].
   - *What rules say:* `NIST AI RMF MEASURE 2.5` (demonstrate validity, reliability, and limits of generalisability) [S3]; `EU AI Act Art. 15` (appropriate accuracy) [S4].

4. **Failure 4 — Excessive Agency & Runaway Tool Permissions**
   - *What breaks:* An AI assistant or agent has write/delete/send permissions it doesn't need — or loops endlessly burning budget (`OWASP LLM03:2026` Excessive Agency / `LLM06:2026` Unbounded Consumption, `ASI02` Tool Misuse, `ASI03` Privilege Abuse) [S1][S2].
   - *How to test it:* Audit every tool the model can call, apply least-privilege scopes, cap loop/token budgets, and test what happens when an attacker triggers high-impact tool calls [S2].
   - *What rules say:* `NIST AI RMF MEASURE 2.6` (stay within risk tolerances and fail safely) [S3] and OWASP's "least agency" design principle [S2].

5. **Failure 5 — Shipping on "Vibe Checks" (No Pre-Launch Eval Baseline)**
   - *What breaks:* A team tweaks a prompt until it looks right twice, ships it, and has zero repeatable evidence of how well it performs — or whether a prompt/model change broke yesterday's accuracy.
   - *How to test it:* Keep a versioned 15–30 case dataset in `Promptfoo` or `Inspect` and re-run it before every prompt, RAG, or model swap [S9][S10].
   - *What rules say:* `NIST AI RMF MAP 2.3` (document TEVV — Test, Evaluation, Verification, Validation — considerations) and `MEASURE 2.5–2.7` [S3].

6. **Failure 6 — Missing or Fake Human Oversight ("Rubber-Stamping")**
   - *What breaks:* Either an AI makes consequential decisions about people completely unattended, or a human clicks "Approve" 50 times an hour without context, authority, or time to verify (**automation bias**).
   - *How to test it:* Walk through the UI as the reviewer: can they see *why* the model scored/flagged a case, spot uncertainty, and genuinely override or stop the workflow [S4][S7]? Is every consequential decision reviewed *before* it takes effect, or only a sample [S7]?
   - *What rules say:* `EU AI Act Art. 14` (oversight tools, automation-bias awareness, override/stop controls for high-risk systems) [S4]; UK ICO guidance on **meaningful human involvement**: review before the decision applies, with authority to change it; spot checks are not enough [S7].

7. **Failure 7 — No Inventory, Audit Trail, or Post-Launch Monitoring**
   - *What breaks:* Nobody knows which AI tools are running, prompts/model versions aren't logged, and drift or incidents go unnoticed after launch.
   - *How to test it:* Check whether you can answer three questions for any live AI output: *what model/prompt ran, what input triggered it, and who reviewed/overrode it?*
   - *What rules say:* `NIST AI RMF GOVERN 1.6` (AI inventory) & `MANAGE 4.1` (post-deployment monitoring, override, incident response) [S3]; `EU AI Act Art. 12` (automatic event logging for high-risk AI) [S4]; and an organisational management system like `ISO/IEC 42001` [S8].

## 5. Recent changes / what's moving
- **OWASP updates (2025 → 2026):** OWASP released a dedicated **Top 10 for Agentic Applications (2026)** (`ASI01–ASI10`) and updated its **LLM Top 10** rankings in 2026 (`Hidden Context Exposure` is new at `LLM08`; `System Prompt Leakage` is no longer a listed name). Use 2026 codes only [S1][S2].
- **EU AI Act timeline (27 Jul 2026 Digital Omnibus):** Annex III high-risk rules (Articles 12, 14, 15) apply from **2 Dec 2027** (not Aug 2026) — avoid citing stale Aug 2026 dates.
- **UK ICO Automated Decision-Making:** Final guidance under the updated UK data framework (`Data (Use and Access) Act`, Articles 22A–22D) published **9 Dec 2026** and marked final. It will inform a statutory code of practice on AI and ADM, still to be developed [S7].
- **NIST draft update (9 Dec 2026):** Draft `SI RMF 2.0` is out for comment until 8 Feb 2027, keeping the same four-function structure [S6].

## 6. Where sources disagree or it's unsettled
- **OWASP numbering shift (2025 vs 2026):** Resolved 13 Dec 2026: both editions are live and most codes moved (e.g. `Excessive Agency` is `LLM06:2025` but `LLM03:2026`). The download button on the 2026 page still links to the 2025 resource. **On camera:** lead with the **failure name**, and always show the year with the code.
- **UK vs EU legal triggers:** Many business AI tools aren't "high-risk" under EU AI Act Annex III, *but* still trigger UK GDPR / DPIA requirements (`ICO`) whenever personal data is processed — say clearly that legal applicability depends on use case, jurisdiction, and role.

## 7. Common misunderstandings
| Misunderstanding | What's actually true | Source |
|---|---|---|
| "Normal unit tests / QA cover our AI feature." | Unit tests verify code paths, not prompt injection, hallucination rates, or automation bias | [S1][S3] |
| "We put a human 'Approve' button, so we're safe from ADM rules." | Human involvement must be meaningful: real review before the decision applies, with authority to change it. Spot checks do not count | [S7] |
| "Running Promptfoo once means the app is safe / compliant." | Tests show performance for the specific cases tested at that moment; frameworks also require governance, oversight, and ongoing monitoring | [S3][S8] |
| "EU AI Act doesn't apply yet, so none of these controls matter today." | UK GDPR/ICO rules and general cybersecurity/accuracy duties apply now, and NIST/OWASP represent live engineering risk today | [S1][S5] |

## 8. Practitioner angle — what to do on Monday _(judgement; mark as my view)_
1. **List every AI tool or workflow you own** (even internal prototypes) — start with visibility (`GOVERN 1.6`) [S3].
2. **Pick your riskiest user-facing or personal-data workflow** and walk it through the 7 checks once.
3. **Write 15–20 messy test cases** (including 5 prompt-injection/edge-case inputs) in `Promptfoo` or `Inspect` so you have a real baseline before tweaking prompts [S9][S10].
4. **Strip unnecessary tool permissions** and verify what happens when personal data hits logs.
5. **Check your "human in the loop":** do they actually have enough context and time to reject bad outputs?

## 9. Artifact idea
**One-Page "AI Pre-Launch 7-Point Failure & Evidence Checklist"** (PDF / spreadsheet):
- One row per failure mode (`1–7`): What can break · Quick test you can run · Official source reference · Evidence to save (`pass / gap / owner`).

## 10. Possible visuals
- **Architecture flow diagram (progressive build):** `Untrusted Input → Context/RAG → LLM → Tools/Actions → Eval Gate → Human Reviewer → Audit Log`, lighting up Failure #1–#7 step by step.
- **7-card summary table** (from `03-cheatsheet.html`): `Failure Mode | How to Test | Governance Hook`.
- Screenshots of official pages only (OWASP GenAI page, NIST AIRC framework graphic, UK AISI Inspect docs, Promptfoo CLI output) — **no ISO standard text on screen.**

## 11. Verify before filming (Nomso)
_OWASP and ICO items were checked by Claude Code on 13 Dec 2026; the boxes are still yours to tick._
- [ ] F1/F3 — Read the OWASP LLM Top 10 **2026** page (not `/llm-top-10/`, which is the 2025 list) → https://genai.owasp.org/top-10-for-llm-applications-2026/
- [ ] F2 — Read the OWASP Top 10 for Agentic Applications 2026 (`ASI01–ASI10`) → https://genai.owasp.org/top-10-for-agentic-applications-2026/
- [ ] F4/F5 — NIST AI 100-1 (`GOVERN 1.6`, `MAP 2.3`, `MEASURE 2.5–2.7`, `MANAGE 4.1`) → https://airc.nist.gov/airmf-resources/playbook/
- [ ] F7–F9 — EU AI Act Articles 12, 14, 15 → https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-12 (and `/article-14`, `/article-15`)
- [ ] F11 — Read the ICO AI accountability chapter, noting the "under review" banner → https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/artificial-intelligence/guidance-on-ai-and-data-protection/what-are-the-accountability-and-governance-implications-of-ai/
- [ ] F12 — Read the ICO final ADM guidance → https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/automated-decision-making/what-does-the-uk-gdpr-say-about-adm/
- [ ] F13 — ISO/IEC 42001 catalogue page (confirm wording stays high-level) → https://www.iso.org/standard/42001
- [ ] F14 — Inspect & Promptfoo pages → https://inspect.aisi.org.uk/ · https://www.promptfoo.dev/

## 12. Sources
| ID | Title | Publisher | Date | URL | Accessed | Tier |
|---|---|---|---|---|---|---|
| S1 | OWASP Top 10 for Large Language Model Applications | OWASP GenAI Security Project | 2026 (2025 list: https://genai.owasp.org/llm-top-10/) | https://genai.owasp.org/top-10-for-llm-applications-2026/ | 13 Dec 2026 | 1 |
| S2 | OWASP Top 10 for Agentic Applications (2026) | OWASP GenAI Security Project | 9 Dec 2025 (2026 edition) | https://genai.owasp.org/top-10-for-agentic-applications-2026/ | 13 Dec 2026 | 1 |
| S3 | NIST AI Risk Management Framework (AI RMF 1.0, NIST AI 100-1) | NIST | Jan 2023 | https://airc.nist.gov/airmf-resources/playbook/ | 12 Dec 2026 | 1 |
| S4 | EU AI Act Service Desk — Articles 12, 14, 15 | European Commission | 2024–2026 | https://ai-act-service-desk.ec.europa.eu/ | 12 Dec 2026 | 1 |
| S5 | Guidance on AI and data protection (Accountability, DPIA, Meaningful human involvement) | UK ICO | 15 Mar 2023 (under review) | https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/artificial-intelligence/guidance-on-ai-and-data-protection/ | 13 Dec 2026 | 1 |
| S6 | NIST drafts updated Super Intelligence Risk Management Framework (SI RMF 2.0) | NIST | 9 Dec 2026 | https://www.nist.gov/node/1914251 | 12 Dec 2026 | 1 |
| S7 | Automated decision-making guidance (final) | UK ICO | 9 Dec 2026 | https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/individual-rights/automated-decision-making/ | 13 Dec 2026 | 1 |
| S8 | ISO/IEC 42001:2023 catalogue page | ISO | Dec 2023 | https://www.iso.org/standard/42001 | 12 Dec 2026 | 1 |
| S9 | Inspect AI framework documentation | UK AISI / Meridian Labs | 2026 | https://inspect.aisi.org.uk/ | 12 Dec 2026 | 1 |
| S10 | Promptfoo documentation (evals & red teaming) | Promptfoo | 2026 | https://www.promptfoo.dev/ | 12 Dec 2026 | 1 |

## 13. For later videos
- **Video 2/3 option:** `ISO 42001 vs AIGP vs NIST AI RMF` (brief already drafted at `research/briefs/iso42001-vs-aigp-vs-nist-ai-rmf.md`).
- **First build & test video:** Build a lightweight AI workflow with Claude Code and run Failure Checks #1–#3 live using `Promptfoo` and `Inspect`.
- **Deep dive on Failure #6:** Human oversight in practice — EU AI Act Art. 14 vs UK ICO ADM rules.
