# Writing Protocols Comparison Reference

Why **Pragmatic Technical English** combines three layers instead of adopting pure ASD-STE100.

## Protocol Matrix

| Protocol | Layer | Core Mechanism | Strength for AI Chat | Main Failure Mode in AI Chat |
| :--- | :--- | :--- | :--- | :--- |
| **ASD-STE100 (Issue 9, 2025)** | Lexical & Syntax | 53 writing rules in 9 sections + about 900 approved words (1 word = 1 meaning); sentence caps of 20 words for procedures and 25 for descriptions (Rules 5.1 and 6.3) [1][2] | Eliminates LLM fluff, hedging, and ambiguous instructions | Sounds robotic; LLMs cannot deterministically enforce the dictionary without an external linter |
| **Attempto Controlled English (ACE)** | Formal Syntax | Strict English subset that compiles unambiguously into first-order logic | Zero logical ambiguity for formal specs | Too rigid and unnatural for everyday chat |
| **E-Prime** | Lexical | Bans all forms of the verb "to be" | Forces active verbs and exposes hidden assumptions | Makes concise definitions awkward |
| **BLUF / Minto Pyramid** | Structure | Conclusion/recommendation first, then grouped supporting logic (MECE), then details | Stops LLMs from burying the answer under preambles | Does not fix wordy or ambiguous sentences inside sections |
| **Smart Brevity (Axios)** | Structure & Scan | "What's new" + "Why it matters" upfront, short paragraphs, bullets, conversational tone | Stays natural; Axios itself reports 40% shorter read times on average (vendor figure) [3] | Can feel newsletter-y on deep technical topics |
| **Information Mapping** | Structure | Modular, labeled blocks across six standardized information types: principle, process, procedure, concept, structure, fact [4] | High scannability for reference docs | Over-templated for quick Q&A |
| **ISO 24495-1:2023 (Plain Language)** | Outcome & Design | Four governing principles: relevant, findable, understandable, usable [5] | Preserves needed technical terms while prioritizing reader utility | High-level principles alone are looser for steering LLM syntax |
| **Orwell's 6 Rules** | Anti-Fluff Filter | Cut cuttable words, short words, active voice, kill dead metaphors, plus Rule 6 escape hatch [6] | Preserves natural human cadence while stripping AI filler | No structural ordering rules |
| **RFC 2119 / 8174 (BCP 14)** | Normative Precision | Uppercase `MUST`, `SHOULD`, `MAY` (and negatives), per RFC 2119 as updated by RFC 8174 [7] | Eliminates ambiguity between hard rules, defaults, and options | Only governs requirement strength, not prose or layout |

## Design Decisions for This Skill

1. **Drop ASD-STE100's dictionary lock**: Keep the spirit of its 53 rules (short sentences, active voice, condition-before-action, one term per concept) without stripping real engineering vocabulary.
2. **Add BLUF + ISO 24495-1 on top**: STE governs sentences, not information hierarchy; BLUF ensures the answer is always in sentence 1.
3. **Keep Orwell's Rule 6**: Prevents the "space alien" tone that makes strict STE tiring in daily use.
4. **Layer RFC 2119 selectively**: Gives engineering specs and ops steps crisp requirement levels without making casual chat stiff.

## Sources

Checked on 2026-12-16. Any number in the matrix without a marker below is
this repo's own judgement, not a cited fact.

1. ASD STEMG FAQ — Issue 9 (January 2025) is current; Part 1 is the writing
   rules and Part 2 is the dictionary. https://www.asd-ste100.org/STE_faq.html
2. Issue 9 detail — 53 rules in 9 sections, a dictionary of about 900
   approved words, and the 20-word and 25-word sentence caps.
   https://www.adverbum.com/post/aecma-simplified-english
3. Axios HQ, Smart Brevity product page — "40% shorter read times, on
   average." https://axioshq.com/smart-brevity
4. Information Mapping method summary — the six information types.
   https://www.edgechat.ai/information-mapping
5. ISO 24495-1:2023, sample text — the four governing principles in the
   standard's own words.
   https://cdn.standards.iteh.ai/samples/78907/d194fac21d6a45f38bfcfec9657f7498/ISO-24495-1-2023.pdf
6. George Orwell, "Politics and the English Language" (1946) — the six rules.
7. RFC 2119 (BCP 14), updated by RFC 8174 — the requirement keywords.
