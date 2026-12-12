# Research brief: ISO 42001 vs AIGP vs NIST AI RMF — which actually matters for your organisation?

| | |
|---|---|
| Video | 0001-iso42001-vs-aigp-vs-nist |
| Route | A — research-first (comparison-level; three-follow-up test by Wed 16 Dec, D27) |
| Viewer | Unified technical-governance lens (D34), **approver-led**: someone newly handed AI governance (privacy, risk, compliance, ops, BA, PM). Builders get the payoff at the close: what a framework won't test for them |
| Researched | 12 Dec 2026 by Claude (claude.ai chat, web research). **Updated 12 Dec 2026** by Claude Code: EN 18286 is now official (F18–F20, F22, sections 2, 4–7); NIST FAQ checked (F21); close reframed for Direction B (F23–F25, sections 2, 4, 8) |
| **Status** | **Draft — not yet verified by Nomso** → change to "Verified by Nomso (<date>)" once section 11 is done |

## 1. The viewer's question and the one outcome
- **Question:** "ISO 42001, AIGP, NIST AI RMF — what's the difference, and which one does my organisation actually need?"
- **Outcome:** after watching, the viewer can explain what each one is in one sentence, and decide which (if any) fits their organisation's situation — using a simple decision sheet.
- **In scope:** what each is, who it's for, whether it's certifiable, cost/access, how they relate, how they relate to the EU AI Act (briefly), the NIST draft update, and why none of them replaces testing the AI system itself (the close).
- **Out of scope:** implementing ISO 42001 clause by clause (Season 3); EU AI Act obligations in detail (Video 6); exam prep for AIGP; how to run an eval (Videos 3–4). See section 13.

## 2. Bottom line (max 5 bullets)
- They are **three different kinds of thing**: ISO/IEC 42001 is a **certifiable management-system standard for organisations** [S1][S13]; the NIST AI RMF is **free, voluntary guidance** for managing AI risk [S2]; AIGP is a **credential for individual professionals** [S7].
- So the real question isn't "which one?" but "which layer do I need?" — **people** (AIGP), **an organised way of working** (NIST AI RMF), **independently certified assurance** (ISO/IEC 42001). They fit together; NIST even publishes a crosswalk mapping its framework to ISO/IEC 42001 [S6].
- **Neither framework equals EU AI Act compliance.** The European Commission says ISO/IEC 42001 helps set up an AI management system, but its goals and definitions are not aligned with the quality management system the AI Act requires [S10]. The AI Act now has its own quality management standard, **EN 18286:2026**, official since 14 Oct 2026 [S19].
- **Live change:** on 9 Dec 2026 NIST released a **draft** successor, the "Super Intelligence Risk Management Framework 2.0" (SI RMF 2.0), open for comment until **8 Feb 2027**. It keeps the same four-function structure and is described as backward-compatible [S4].
- Practical default for most organisations starting out: **use NIST's structure now (free), build people's competence (e.g. AIGP), and pursue ISO/IEC 42001 certification when customers, procurement or your board need independent proof.** _(Judgement — not a sourced fact; present as my view.)_ Whichever you pick, **someone still has to test the AI system itself**: NIST says to test before deployment and regularly in operation [S20], but no framework or certificate runs that test for you.

## 3. Key facts
| # | Claim | Source + section/page | Type | Confidence |
|---|---|---|---|---|
| F1 | ISO/IEC 42001:2023 "Information technology — Artificial intelligence — Management system", edition 1, published 18 Dec 2023; no amendments listed | [S1] ISO product page | Primary | Verified |
| F2 | ISO/IEC 42001 specifies requirements for establishing, implementing, maintaining and continually improving an AI management system (AIMS); aimed at organisations of any size developing, providing or using AI-based products or services | [S1] | Primary | Verified |
| F3 | Accredited certification to ISO/IEC 42001 exists: UKAS runs accreditation for AI management system certification | [S13] UKAS AIMS page | Primary (accreditation body) | Verified |
| F4 | ISO/IEC 42006:2025 (published July 2025) sets additional requirements for bodies that audit and certify AIMS against ISO/IEC 42001 | [S12] ISO page | Primary | Verified |
| F5 | BSI announced (17 Nov 2025) it was the first certification body accredited by UKAS (and RvA) to certify ISO/IEC 42001 | [S14] BSI press release | Secondary (company claim) | Secondary-only |
| F6 | ISO/IEC 42001 is a paid standard (purchase from ISO/national bodies) | [S1]; fact-check log | Primary | Verified — confirm price on screen only if shown on ISO/BSI page |
| F7 | NIST AI RMF 1.0 (NIST AI 100-1) released 26 Jan 2023 | [S5] NIST SI RMF development page; [S3] | Primary | Verified |
| F8 | The NIST AI RMF is intended for voluntary use | [S2] NIST AI RMF page | Primary | Verified |
| F9 | Four core functions: Govern, Map, Measure, Manage | [S3]; [S4] (graphic); [S6] | Primary | Verified |
| F10 | NIST released the Generative AI Profile (NIST AI 600-1) on 26 Jul 2024 | [S2] | Primary | Verified |
| F11 | 9 Dec 2026: NIST released a draft "Super Intelligence Risk Management Framework 2.0" (SI RMF 2.0, NIST SP 2400-101 ipd), described as the successor to AI RMF 1.0 and backward-compatible; overall structure unchanged — four core functions, 72 subcategories; comments until 8 Feb 2027; webinar 15 Dec 2026 | [S4] NIST news release; [S5]; [S18] draft PDF | Primary | Verified |
| F12 | The renaming follows US Executive Order 14434 ("Inaugurating the Era of Super Intelligence", 29 Sep 2026), under which NIST uses "super intelligence" in place of "artificial intelligence" in its communications | [S4] footnote | Primary | Verified |
| F13 | NIST publishes an official crosswalk mapping AI RMF to ISO/IEC 42001 (prepared against the FDIS draft of 42001) | [S6] NIST AIRC crosswalk PDF | Primary | Verified |
| F14 | AIGP (IAPP) is a credential demonstrating a professional's competency in AI governance, for professionals across industries | [S7] IAPP AIGP page | Primary | Verified |
| F15 | AIGP Body of Knowledge v2.1, effective 2 Feb 2026, four domains (foundations; laws, standards and frameworks; governing development; governing deployment and use) | [S8] BoK v2.1 PDF | Primary | Verified |
| F16 | AIGP exam: 100 questions (85 scored); fee USD649 IAPP members / USD799 non-members | [S9] IAPP candidate handbook | Primary | Verified |
| F17 | European Commission: ISO/IEC 42001 helps set up an AI management system, but its goals and definitions are not aligned with the AI Act's required quality management system | [S10] EC "Understanding standardisation" FAQ | Primary | Verified |
| F18 | **EN 18286:2026** ("Artificial intelligence – Quality management system for EU AI Act regulatory purposes") is a harmonised standard under the AI Act. Decision dated 12 Oct 2026; published and in force 14 Oct 2026 | [S19] Arts. 1–2 and Annex | Primary | Verified |
| F19 | Following EN 18286 gives a presumption of conformity **only for the AI Act requirements it covers**. It is designed to help **providers of high-risk AI systems** meet Article 17 (quality management system). Using it is voluntary | [S19] recitals 1, 3 and 6; [S11]; [S22] Art. 40(1) | Primary | Verified |
| F20 | ISO/IEC 42001 on its own does not give a presumption of conformity with the AI Act | [S15] TÜV; [S21] Orrick. Consistent with [S10], and with [S19], whose Annex lists only EN 18286 | Secondary ×2 | Secondary-only — safe on camera: "42001 on its own doesn't give you that legal presumption" |
| F21 | There is no certification against the NIST AI RMF | NIST's FAQ calls it a voluntary framework and doesn't mention certification at all [S23]; no NIST scheme found | — | **Unverified as stated** — say "it's voluntary guidance, and I couldn't find any official NIST certificate for it" |
| F22 | The Commission asked for standards in ten areas (e.g. risk management, datasets, human oversight, cybersecurity). CEN and CENELEC are still working on them; EN 18286 is the only one found in the Official Journal so far | [S11] (page updated 25 Nov 2026); [S19] Annex | Primary | Verified as of 12 Dec 2026 — **recheck week of filming** |
| F23 | NIST AI RMF 1.0: AI systems should be tested before deployment and regularly while in operation | [S20] section 5.3 (Measure) | Primary | Verified |
| F24 | EU AI Act: high-risk AI systems must be tested, in any event before being placed on the market or put into service, against metrics defined in advance | [S22] Art. 9(6) and 9(8) | Primary | Verified |
| F25 | Accredited ISO/IEC 42001 certification means an organisation's AI **management system** has been independently assessed | [S13] UKAS AIMS page | Primary (accreditation body) | Verified. The page doesn't say individual AI systems are excluded, so "it isn't a test result for each AI tool" is **my reading** — present it that way |

## 4. How it fits together
**Start with the category error.** People compare these three as if they were rival products. They aren't the same kind of thing:

1. **AIGP — the person.** A professional credential from the IAPP that shows an individual understands AI governance [S7]. Its syllabus (Body of Knowledge v2.1) covers foundations, how laws/standards/frameworks apply to AI, governing development, and governing deployment and use [S8]. It says nothing about whether an *organisation* governs AI well. Analogy: a qualified accountant vs an audited set of accounts.

2. **NIST AI RMF — the playbook.** Free, voluntary US guidance for managing AI risk [S2][S3], organised around four functions — Govern, Map, Measure, Manage [S3]. Companion resources include a Playbook and a Generative AI Profile (AI 600-1, July 2024) [S2]. Because it's voluntary guidance, there's nothing to "pass" — organisations use it to structure their approach. **Live change:** NIST has just published a draft successor, SI RMF 2.0 (9 Dec 2026), renamed after a US Executive Order, keeping the same four functions and 72 subcategories and described as backward-compatible; comments close 8 Feb 2027 [S4]. For a viewer, the practical message is: *the structure you learn now still applies; watch for the final version.*

3. **ISO/IEC 42001 — the certifiable management system.** An international standard (Dec 2023) setting requirements for an organisation's AI management system — how it plans, runs, checks and improves its AI governance [S1]. Organisations can be independently certified by accredited certification bodies; UKAS runs accreditation for this in the UK [S13], and ISO/IEC 42006:2025 sets the rules for those certification bodies [S12]. This is the "proof to outsiders" layer.

**How they connect.** NIST's official crosswalk maps AI RMF outcomes to ISO/IEC 42001 clauses and controls [S6] — e.g. AI RMF's requirement to inventory AI systems maps into 42001's objectives and controls. So an organisation using NIST's structure is doing groundwork that counts towards 42001. A team with AIGP-trained people is better placed to do both.

**Where the EU AI Act sits.** The AI Act is law; these are not. The Commission explicitly says ISO/IEC 42001's goals and definitions are not aligned with the AI Act's quality management system requirement [S10]. The Act has its own route: follow a harmonised standard listed in the Official Journal and you are presumed to meet the requirements that standard covers [S22]. The first one is now official — **EN 18286:2026**, on quality management, published 14 Oct 2026 [S19]. It's aimed at *providers* of high-risk AI systems, and it's voluntary [S11]. Message: *42001 is a strong foundation, not an AI Act compliance certificate. For the Act's quality management duty, the standard to know is EN 18286 — and even that only covers part of the law.*

**Keep it to 30–45 seconds.** EN 18286 is a fourth name in a video about three. Most viewers will *use* AI rather than provide high-risk AI systems, so one clear mention is enough.

**The close: what none of them does for you (Direction B).** Look back at the three layers:
- AIGP is about the **person** [S7].
- ISO/IEC 42001 certification is about the **organisation's management system** [S13].
- NIST AI RMF **tells you to test** — before deployment and regularly in operation [S20] — but it's guidance, so nobody runs the test for you.

So an organisation can have all three and still not know whether its CV-screening tool treats people fairly _(my reading; the example is the Season 1 system, D31)_. For high-risk AI, the EU AI Act makes testing a legal duty [S22]. That gap between the framework and the working system is what this channel covers: *build it, try to break it, then show the controls and the evidence.*

## 5. Recent changes / what's moving
- **9 Dec 2026 — NIST SI RMF 2.0 draft** (successor to AI RMF 1.0; comments to 8 Feb 2027; webinar 15 Dec) [S4]. The video goes out on 1 Jan, mid-consultation: say "draft", give the dates, and avoid predicting the final text.
- **July 2025 — ISO/IEC 42006** published (rules for 42001 certification bodies) [S12]; **Nov 2025 — first UKAS-accredited 42001 certification** announced by BSI [S14].
- **2 Feb 2026 — AIGP BoK v2.1** in force [S8]; IAPP usually refreshes AIGP each February (fact-check log) — check for a Feb 2027 change before publishing evergreen claims about the exam.
- **14 Oct 2026 — EN 18286:2026 became the first official AI Act harmonised standard** [S19]. It entered public enquiry as a draft (prEN 18286) on 30 Oct 2025 [S11]; the "pr" is dropped now. The Commission asked for standards in ten areas and work on them continues [S11]; I found no others published as of 12 Dec 2026 — recheck the week of filming.
- **AI Act timeline** — high-risk obligations moved to 2 Dec 2027 (stand-alone) / 2 Aug 2028 (embedded) by the Digital Omnibus (fact-check log). Some 2026 secondary content still says Aug 2026 [S17] — don't repeat it.

## 6. Where sources disagree or it's unsettled
- **Is AI RMF 1.0 "replaced"?** NIST calls SI RMF 2.0 the successor, but it's a draft and NIST's page doesn't say when it takes effect [S4]. Safe reading: *AI RMF 1.0 is the published framework; 2.0 is a draft under consultation.*
- **Harmonised standards status — the Commission's own pages don't match.** The FAQ [S10] still says the first standards are "expected" in 2026, but it was last updated 10 Mar 2026. The Official Journal decision [S19] and the policy page [S11] (updated 25 Nov 2026) show EN 18286 is published. Safe reading: *the first one is official; more are being developed.* Don't screenshot the FAQ's "expected in 2026" text.
- **What EN 18286 covers exactly.** The decision doesn't list article numbers. The Commission's policy page ties it to Article 17 [S11]; one law firm says Articles 11(1) and 17(1) [S21]. Safe reading: *"the Act's quality management requirement"* — leave out article numbers on camera.
- **Outdated AI Act dates in secondary sources** — e.g. a May 2026 industry whitepaper states Annex III obligations became enforceable on 2 Aug 2026 [S17], which the Digital Omnibus changed. Use primary/official dates only.

## 7. Common misunderstandings
| Misunderstanding | What's actually true | Source |
|---|---|---|
| "We can get NIST AI RMF certified." | It's voluntary guidance. NIST's FAQ doesn't mention any certification, and I found no official scheme (F21 wording). | [S2][S23] |
| "ISO 42001 certification = EU AI Act compliance." | The Commission says 42001's goals and definitions aren't aligned with the Act's quality management system. The Act's own standard for that is EN 18286:2026. | [S10][S19] |
| "Then EN 18286 = EU AI Act compliance." | No. The presumption only reaches the requirements the standard covers, and it's aimed at providers of high-risk systems. | [S11][S19][S22] |
| "We're certified, so our AI has been tested." | Certification assesses the management system. Testing each AI system is separate work _(second sentence is my reading)_. | [S13][S20] |
| "AIGP certifies our organisation." | AIGP is a credential for individuals. | [S7] |
| "We have to pick one." | They're different layers; NIST publishes a crosswalk to 42001. | [S6] |
| "NIST has scrapped the AI RMF." | A draft successor (SI RMF 2.0) is out for comment; structure unchanged, backward-compatible. | [S4] |
| "Anyone offering a 42001 certificate is legitimate." | Look for accredited certification (e.g. UKAS-accredited bodies); ISO/IEC 42006 sets the rules for certifiers. | [S12][S13] |

## 8. Practitioner angle — what to do on Monday _(judgement; mark as my view)_
1. **Start an AI inventory** — you can't govern what you can't see (AI RMF Govern 1.6 maps to inventory controls in the crosswalk [S6]). _(Sets up Video 2.)_
2. **Name your driver:** customer/procurement assurance → 42001 matters; EU market exposure → AI Act obligations matter (and 42001 helps but doesn't satisfy them); internal maturity only → NIST structure is enough to start.
3. **Use the NIST four functions as your first structure** — free, flexible, and maps to 42001 later.
4. **Invest in people** — a credential like AIGP is for you or your team, not a substitute for an organisational system.
5. **If certification is on the table**, do a gap assessment against 42001 and use an accredited certification body.
6. **Pick one AI system you already use and ask: "When was it last tested, against what, and where is that written down?"** If nobody can answer, that's your first gap — whichever framework you choose. NIST asks for testing before deployment and regularly in operation [S20].

**Close direction (reframed for Direction B, D36)** _— points for the voice memo, not a script:_
- Land the answer first: three layers, pick the one that matches your driver.
- Then the turn: "None of these three tests your AI for you."
- Leave the viewer with the question in step 6.
- Lead into Video 2 (the AI inventory and risk register): you can't test what you haven't listed.
- **Say what's coming, not what's been done.** On 1 Jan no build or test has been published, so use "this season I'm going to build an AI hiring tool and try to break it", never "I test AI systems".

## 9. Artifact idea
**"Which framework applies?" one-page decision sheet** (PDF + spreadsheet version):
- Comparison table: what it is · who it applies to · certifiable? · mandatory? · cost/access · owner body · best for.
- Five questions → recommendation (e.g. "Do customers ask for independent proof?" "Do you place AI systems on the EU market?" "Do you have an AI inventory?"), plus one closing check whatever the result: "When was each AI system last tested, and where's the evidence?"
- "Common myths" box and a sources footer.

## 10. Possible visuals
- **Three-layer diagram:** Person (AIGP) → Way of working (NIST AI RMF) → Certified management system (ISO/IEC 42001), with the EU AI Act as "the law above". **For the close**, add a fourth box underneath — "The AI system itself: tested?" — left empty with a question mark.
- **Comparison table** (cheat-sheet section) built progressively, one row at a time.
- **Timeline:** Jan 2023 NIST AI RMF 1.0 · Dec 2023 ISO/IEC 42001 · Jul 2024 GenAI Profile · Jul 2025 ISO/IEC 42006 · Feb 2026 AIGP BoK v2.1 · Oct 2026 EN 18286 · Dec 2026 SI RMF 2.0 draft.
- Screenshots: NIST AI RMF page, NIST 9 Dec news release, ISO 42001 product page (catalogue page only — **no standard text**), EC standardisation policy page (not the out-of-date FAQ), the EN 18286 Official Journal decision, IAPP AIGP page.

## 11. Verify before filming (Nomso)
- [ ] F1/F2 — ISO 42001 page: title, date, scope → https://www.iso.org/standard/42001
- [ ] F3 — UKAS AIMS accreditation page → https://www.ukas.com/accreditation/about/developing-new-programmes/development-programmes/aims/
- [ ] F4 — ISO/IEC 42006 page → https://www.iso.org/standard/42006
- [ ] F8/F9 — NIST AI RMF page (voluntary; four functions) → https://www.nist.gov/itl/ai-risk-management-framework
- [ ] F11/F12 — NIST 9 Dec 2026 release (draft, dates, structure, EO reference) → https://www.nist.gov/node/1914251
- [ ] F13 — NIST crosswalk AI RMF ↔ ISO/IEC 42001 → https://airc.nist.gov/docs/NIST_AI_RMF_to_ISO_IEC_42001_Crosswalk.pdf
- [ ] F14/F15 — IAPP AIGP page + BoK v2.1 → https://iapp.org/certify/aigp
- [ ] F17 — EC standardisation FAQ wording on 42001 → https://digital-strategy.ec.europa.eu/en/faqs/understanding-standardisation-ai-act
- [ ] F18/F19 — EN 18286 decision: one page, read it all → https://eur-lex.europa.eu/eli/dec_impl/2026/2274/oj
- [ ] F19/F22 — Commission policy page: EN 18286 purpose, "voluntary", other standards in development → https://digital-strategy.ec.europa.eu/en/policies/ai-act-standardisation
- [ ] F23 — NIST Core, section 5.3: testing before deployment and in operation → https://airc.nist.gov/airmf-resources/airmf/5-sec-core/
- [ ] F24 — EU AI Act Article 9, paragraphs 6 and 8 → https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-9
- [ ] F25 — UKAS page (same link as F3): certification is of the management system
- [ ] F21 — NIST FAQ: "voluntary", nothing on certification → https://www.nist.gov/itl/ai-risk-management-framework/ai-risk-management-framework-faqs (use the F21 wording, or drop the line)
- [ ] Re-check section 5 the week of filming (NIST webinar 15 Dec; any AIGP Feb 2027 notice).
- [ ] Three-follow-up test (D27) by Wed 16 Dec: e.g. "Can a company be NIST certified?", "Does ISO 42001 make us AI Act compliant?", "Should I get AIGP or should my company get 42001?", "If we follow EN 18286, are we compliant?"

**Neutrality note:** the NIST renaming follows a US Executive Order. Describe it factually (what, when, what changes for practitioners); no opinion on US politics.

## 12. Sources
| ID | Title | Publisher | Date | URL | Accessed | Tier |
|---|---|---|---|---|---|---|
| S1 | ISO/IEC 42001:2023 — AI management system (catalogue page) | ISO | 2023-12 | https://www.iso.org/standard/42001 | 12 Dec 2026 | 1 |
| S2 | AI Risk Management Framework (programme page) | NIST | updated 2026 | https://www.nist.gov/itl/ai-risk-management-framework | 12 Dec 2026 | 1 |
| S3 | NIST AI 100-1: AI RMF 1.0 | NIST | Jan 2023 | https://doi.org/10.6028/NIST.AI.100-1 | 12 Dec 2026 | 1 |
| S4 | NIST drafts updated Super Intelligence Risk Management Framework, seeks public comment | NIST | 9 Dec 2026 | https://www.nist.gov/node/1914251 | 12 Dec 2026 | 1 |
| S5 | SI / AI RMF development page | NIST | updated 9 Dec 2026 | https://www.nist.gov/itl/si-risk-management-framework/si-ai-rmf-development | 12 Dec 2026 | 1 |
| S6 | Crosswalk: NIST AI RMF to ISO/IEC (FDIS) 42001 | NIST AIRC | 2023 | https://airc.nist.gov/docs/NIST_AI_RMF_to_ISO_IEC_42001_Crosswalk.pdf | 12 Dec 2026 | 1 |
| S7 | AIGP certification page | IAPP | — | https://iapp.org/certify/aigp | 12 Dec 2026 | 1 |
| S8 | AIGP Body of Knowledge and Exam Blueprint v2.1 | IAPP | eff. 2 Feb 2026 | via https://iapp.org/certify/aigp | 6 Dec 2026 | 1 |
| S9 | AIGP candidate handbook (fees, exam) | IAPP | — | https://iapp.org/certify/aigp-candidate-handbook | 7 Dec 2026 | 1 |
| S10 | Understanding standardisation of the AI Act (FAQ) — out of date on EN 18286 | European Commission | updated 10 Mar 2026 | https://digital-strategy.ec.europa.eu/en/faqs/understanding-standardisation-ai-act | 12 Dec 2026 | 1 |
| S11 | AI Act standardisation (policy page; EN 18286) | European Commission | updated 25 Nov 2026 | https://digital-strategy.ec.europa.eu/en/policies/ai-act-standardisation | 12 Dec 2026 | 1 |
| S12 | ISO/IEC 42006:2025 | ISO | 2025-07 | https://www.iso.org/standard/42006 | 12 Dec 2026 | 1 |
| S13 | AI management systems accreditation programme | UKAS | — | https://www.ukas.com/accreditation/about/developing-new-programmes/development-programmes/aims/ | 12 Dec 2026 | 1 |
| S14 | BSI first to gain UKAS and RvA accreditation to certify ISO/IEC 42001 | BSI | 17 Nov 2025 | https://www.bsigroup.com/en-NZ/insights-and-media/media-centre/press-releases/2025/november/bsi-becomes-the-first-certification-body-accredited-by-ukas-and-rva-to-deliver-certification-for-isoiec-42001/ | 12 Dec 2026 | 2 |
| S15 | Harmonisierte Normen zum EU AI Act | TÜV Rheinland Consulting | 2026 | https://consulting.tuv.com/aktuelles/ki-im-fokus/harmonisierte-normen-ai-act | 12 Dec 2026 | 2 |
| S16 | NIST AI 600-1 Generative AI Profile | NIST | 26 Jul 2024 | via S2 | 12 Dec 2026 | 1 |
| S17 | EU AI Act Compliance: Mapping ISO 42001 and prEN 18286 (whitepaper) — cited only as an example of outdated dates | Cloud Security Alliance | 6 May 2026 | https://labs.cloudsecurityalliance.org/ | 12 Dec 2026 | 2 |
| S18 | SI RMF 2.0 Initial Public Draft (NIST SP 2400-101 ipd) | NIST | 9 Dec 2026 | https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.2400-101.ipd.pdf | 12 Dec 2026 | 1 |
| S19 | Commission Implementing Decision (EU) 2026/2274 on the harmonised standards for high-risk AI systems | European Commission (EUR-Lex) | 12 Oct 2026, OJ 14 Oct 2026 | https://eur-lex.europa.eu/eli/dec_impl/2026/2274/oj | 12 Dec 2026 | 1 |
| S20 | NIST AI RMF 1.0, section 5 (Core) | NIST AIRC | Jan 2023 | https://airc.nist.gov/airmf-resources/airmf/5-sec-core/ | 12 Dec 2026 | 1 |
| S21 | First Harmonised Technical Standard Published Under the EU AI Act | Orrick | 27 Oct 2026 | https://www.orrick.com/en/Insights/2026/10/First-Harmonised-Technical-Standard-Published-Under-the-EU-AI-Act | 12 Dec 2026 | 2 |
| S22 | EU AI Act, Arts. 9, 17 and 40 (text as at 27 Jul 2026) | European Commission AI Act Service Desk | 27 Jul 2026 | https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-9 · [17](https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-17) · [40](https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-40) | 12 Dec 2026 | 1 |
| S23 | AI RMF FAQs | NIST | updated 13 Aug 2026 | https://www.nist.gov/itl/ai-risk-management-framework/ai-risk-management-framework-faqs | 12 Dec 2026 | 1 |

## 13. For later videos
- **NIST SI RMF 2.0: what changed from 1.0** — once the final version lands (or a short explainer during the comment period). US-policy framing: keep strictly factual.
- ISO/IEC 42001 implementation series (Season 3); ISO/IEC 42005 (AI impact assessment) and 23894 (AI risk guidance), which NIST also crosswalks.
- EN 18286:2026 and AI Act quality management systems (Season 4).
- How to actually run the tests: Videos 3–5 (build, evals, results to controls).
- AI inventory build (Video 2) — natural follow-on from section 8 step 1.
