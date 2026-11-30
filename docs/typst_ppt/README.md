# Project Graze: 10-minute presentation

A Typst + [Touying](https://touying-typ.github.io/docs/intro) deck (metropolis theme, 16:9) built from `Graze_SE1_Documentation.docx`.

## Build

```sh
typst compile docs/typst_ppt/slides.typ        # writes slides.pdf
typst watch   docs/typst_ppt/slides.typ        # live rebuild while editing
```

The first build downloads `@preview/touying:0.8.0` (needs internet). Speaker notes are embedded in the PDF, so a presenter view is available with [pdfpc](https://pdfpc.github.io/): `pdfpc docs/typst_ppt/slides.pdf`.

## Files

- `slides.typ`: deck source; each slide's `#speaker-note` holds that slide's lines from `script.md`
- `script.md`: the full 10-minute speaker script, with slide numbers, speakers and timing
- `slides.pdf`: compiled deck
- `assets/`: logo, WBS diagram and resource histogram, extracted from the docx
- `uipictures/`: app screenshots used on the slides

## Timing (about 130 words per minute)

Slide numbers are PDF pages (the title slide is 1, and section dividers count). The full text is in [script.md](script.md).

| Slide | Title | Speaker | Time | Running |
|---|---|---|---|---|
| 1 | Title | Dan | 0:19 | 0:19 |
| 2 | Overview & Objectives (section divider) | Dan | 0:04 | 0:24 |
| 3 | The problem | Dan | 0:47 | 1:11 |
| 4 | Our solution: Project Graze | Dan | 0:42 | 1:53 |
| 5 | Users & scope | Zeki | 0:42 | 2:35 |
| 6 | Objectives | Zeki | 0:30 | 3:04 |
| 7 | Process Model & User Stories (section divider) | Liam | 0:06 | 3:10 |
| 8 | Big Bang Model | Liam | 0:44 | 3:54 |
| 9 | Managing the Big Bang risks | Liam | 0:39 | 4:33 |
| 10 | US-01: Sculpt & predict | Dan | 0:27 | 5:00 |
| 11 | US-02: Site Probe | Liam | 0:33 | 5:34 |
| 12 | US-03: Model Report | Zeki | 0:20 | 5:54 |
| 13 | US-04: Walk mode | Dan | 0:26 | 6:20 |
| 14 | US-05: Herd simulation | Dan | 0:18 | 6:38 |
| 15 | Project Planning (section divider) | Liam | 0:04 | 6:42 |
| 16 | Schedule: Gantt chart | Liam | 0:36 | 7:19 |
| 17 | Work Breakdown Structure | Liam | 0:20 | 7:39 |
| 18 | Resources & histogram | Zeki | 0:42 | 8:20 |
| 19 | Risks & Budget (section divider) | Zeki | 0:03 | 8:23 |
| 20 | Risk register | Zeki | 0:34 | 8:57 |
| 21 | Estimated budget | Zeki | 0:26 | 9:23 |
| 22 | Conclusion | Dan | 0:37 | 10:00 |
| 23 | Thank you / Questions | Dan | 0:05 | 10:05 |

Per speaker: Dan 3:46 · Zeki 3:16 · Liam 3:03. Total about 10:05, then Q&A (2–5 min).

## Likely Q&A prep

- **Why Big Bang and not Scrum?** Three people, a 7-day build, no client to review sprints, and open-ended features. Its risks (scope, integration) are covered by the cut order, the feature contract, PRs and 185 tests.
- **Is the model good enough?** It is modest on unseen areas (macro-F1 0.385 vs 0.355 baseline), so the app shows confidence, low-trust cells and limits everywhere. It is for education only.
- **Why softmax regression?** Five models were compared with leave-one-area-out validation, and the selection rule was fixed before seeing results.
- **Why is the budget so low?** Owned laptops, open-source tools, the Cloudflare free plan. Labor is notional. The cash cost is ₱2,768.
