#import "@preview/touying:0.8.0": *
#import themes.metropolis: *

#let forest = rgb("#2f6b3a")
#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  header: self => box(inset: (y: 0.35em), utils.display-current-heading(setting: utils.fit-to-width.with(grow: false, 100%), depth: self.slide-level)),
  header-right: none,
  config-page(margin: (top: 3.8em, bottom: 1.5em, x: 2em)),
  config-info(
    title: [Project Graze],
    subtitle: [A Rewilding Sandbox Powered by a Terrain-to-Habitat Classifier],
    author: [Team Graze · BSCS 3IS1 · Paco, De Roxas, Viray],
    date: [CMSC 309 Software Engineering 1 · December 1, 2026],
    institution: [Laguna State Polytechnic University · College of Computer Studies],
    logo: image("assets/logo.jpg", height: 2.2em),
  ),
  config-colors(
    primary: rgb("#d98a1c"),
    primary-light: rgb("#d9cfb8"),
    secondary: forest,
    neutral-lightest: rgb("#fbfaf6"),
    neutral-dark: forest,
    neutral-darkest: rgb("#1f2a22"),
  ),
)

#set text(font: "Noto Sans", size: 20pt)
#set table(stroke: 0.5pt + luma(190), inset: 6pt)
#show table.cell.where(y: 0): set text(weight: "bold", fill: white)
#let head(..cols) = table.header(..cols.pos().map(c => table.cell(fill: forest, c)))
#let shot(path, ..args) = box(stroke: 1pt + luma(200), image(path, ..args))

#title-slide()[
#speaker-note[Dan (0:19). Good morning, Ma'am, and good morning, everyone. We are Team Graze from BSCS 3IS1. I'm Dan Rev Paco, and with me are Zeki Viray and Liam De Roxas. Today we will present Project Graze: a rewilding sandbox powered by a terrain-to-habitat classifier.]
]

= Overview & Objectives
#speaker-note[Dan (0:04). Let's start with the problem we wanted to solve.]

== The problem
- Terrain shapes vegetation: *elevation, slope, aspect, distance to water*.
- Students meet this through *static* maps and tables: one fixed answer, no "what if".
- GIS tools are built for professionals: real map layers, steep learning curve.
- ML is shown as *one accuracy number*: no confidence, no failure cases, so predictions get read as fact.

#v(0.6em)
#align(center, text(fill: forest, weight: "bold")[Need: a small, free tool where you change the land and watch a model respond, with its limits shown.])

#speaker-note[Dan (0:47). Terrain and vegetation are closely linked: elevation, slope, the direction a slope faces and the distance to water all decide which trees can grow. But students usually learn this from static maps and tables that show one fixed answer, so you can't ask "what if I change the land?" GIS tools can, but they are built for professionals. And machine learning is often shown as one accuracy number, with no sense of how sure the model is, so learners take predictions as fact. We wanted a small, free tool where you change the land, watch a model respond, and see its limits.]

== Our solution: Project Graze
#grid(columns: (1fr, 1.25fr), gutter: 1em,
  text(size: 0.85em)[
    - Web app: sculpt a *128 × 128* valley (30 m cells) in 3D
    - Browser classifier predicts *7 forest cover types* per cell, re-run after every edit
    - Trained on *Covertype*: 581,012 cells, Roosevelt National Forest, Colorado
    - Site Probe · Walk mode · Herd sim · Model Report · Responsible Use
    - No server needed for predictions, no accounts, no personal data
  ],
  shot("uipictures/UI.png", width: 100%),
)
#speaker-note[Dan (0:42). That tool is Project Graze. You sculpt a 128 by 128 valley in 3D, each cell 30 by 30 meters. A classifier trained on the Covertype dataset, 581,012 cells from a Colorado forest, predicts the forest cover of every cell after every edit. It runs in the browser, so there is no server cost and no personal data. Around it we built a Site Probe, a walk mode, a herd simulation, and pages that explain the model and its limits. Zeki will now walk us through our users, scope and objectives.]

== Users & scope
*Users:* ML / environmental-science students · instructors and reviewers · curious learners. Educational only.
#v(0.3em)
#text(size: 0.8em, table(columns: (1fr, 1fr),
  head[In scope][Out of scope],
  [3D sandbox: seeded terrain, water, raise / lower / flatten brushes], [Real forestry, conservation or land-use decisions],
  [Browser classifier, 7 classes, cover / confidence / low-trust overlays], [Regions outside the 4 Colorado training areas],
  [Site Probe, walk mode, herd sim, Model Report, Responsible Use], [Accounts, sign-in, analytics, personal data],
  [Save & share world as offline code, optional Worlds API], [In-browser training, custom 3D models, native mobile apps],
))
#speaker-note[Zeki (0:42). Thank you, Dan. Our users are students in machine learning or environmental science, instructors and reviewers, and curious learners. On the left is what we deliver: the 3D sandbox, the browser classifier with its overlays, the probe and simulation pages, and save and share. On the right is what we left out on purpose: real land-use decisions, regions outside the training areas, accounts and personal data, and native apps. We drew this line early, because the biggest danger of a tool like this is treating a classroom prediction as real advice.]

== Objectives
*General:* a browser-based terrain sandbox that predicts forest cover from terrain and shows its predictions, uncertainty and limits *honestly*.
#v(0.3em)
#set enum(numbering: "1.")
+ 3D sandbox with seeded generator, brushes, cover / confidence / low-trust overlays
+ Train on Covertype (terrain only), compare *5 models* with leave-one-area-out validation, select by a rule fixed *before* results
+ Run the model in-browser; Site Probe with probabilities, sensitivity, out-of-range warnings
+ Model Report + Responsible Use pages: metrics, limits, safeguards
+ Walk mode + herd simulation on predicted cover, rules labeled as assumptions
#speaker-note[Zeki (0:30). Our general objective is a browser-based sandbox that predicts forest cover from terrain and shows its predictions, uncertainty and limits honestly. The five specific objectives map to the app: the sandbox; comparing five models with a selection rule written before seeing results; the Site Probe; the report pages; and walk mode with the herd simulation. Liam will now explain how we organized the work.]

= Process Model & User Stories
#speaker-note[Liam (0:06). Thank you, Zeki. Let's look at our process model and our user stories.]

== Big Bang Model
No formal requirements / design / test phases: *build first*, let requirements emerge, then integrate.
#v(0.3em)
*Why it fits Graze*
- *3 members, short timeline*: code written in *7 days* (Nov 12–18, 2026)
- *No outside client*: nobody needs to sign off a fixed spec
- *Open-ended goal*: walk mode, backdrop, herd sim were explored and kept if they worked
- *Separate roles* (World · App & Sim · ML), so we could build in parallel
#speaker-note[Liam (0:44). We used the Big Bang Model: no formal requirements, design or testing phases. We build first, let the requirements take shape, and then join everything into one product. It fits Graze for four reasons. We are three people on a short timeline, and the code was written in seven days, November 12 to 18. There is no outside client to sign off a fixed spec. Features like walk mode and the herd simulation were experiments, so we built them and kept what worked. And our three roles are separate modules we could build in parallel.]

== Managing the Big Bang risks
#grid(columns: (1fr, 1.3fr), gutter: 1em,
  [
    *Known costs:* scope growth, late integration surprises.
    #v(0.3em)
    *Our controls*
    - One shared *feature contract* (same terrain-to-input code everywhere)
    - Role notes with a *cut order*
    - Merges via pull requests (\#1–\#4)
    - *185 automated tests* in place of a test phase
  ],
  text(size: 0.72em, table(columns: (auto, 1fr),
    head[Practice][Output],
    [Kickoff], [Feature contract, role notes],
    [Build (the "bang")], [ML pipeline, 3D world, app shell, Site Probe],
    [Integrate & refactor], [One running app (PRs \#1–\#4)],
    [Test & stabilize], [Passing tests, frozen model (planned)],
    [Release], [Cloudflare deploy, demo video (planned)],
  )),
)
#speaker-note[Liam (0:39). Big Bang has known costs: scope can grow, and parts built separately may not fit. We controlled that with one shared feature contract, so the world, the app and the training code all turn terrain into model inputs with the same function; role notes with a cut order; pull requests for every merge; and 185 automated tests in place of a testing phase. The table shows how the work actually flowed, from kickoff to the planned release. Dan will now present our first user story.]

== US-01: Sculpt & predict
#grid(columns: (1fr, 1fr), gutter: 1em,
  text(size: 0.8em)[
    _As a student, I want to raise, lower or flatten the terrain and see the predicted cover update._ \ #text(size: 0.85em, fill: luma(110))[Priority: High · Objective 1]

    *Functionality:* after a brush stroke, all *16,384* cells are re-predicted and class shares update.

    *Usability:* one selector switches Terrain / Predicted cover / Confidence; legend names all 7 classes.

    *Performance:* cover map repainted within *500 ms* of the stroke ending (proposed target).
  ],
  align(center, shot("uipictures/Sandbox.png", height: 10.5em)),
)
#speaker-note[Dan (0:27). Each of our five user stories has functionality, usability and performance criteria. US-01 is the core: as a student, I want to sculpt the terrain and see the predicted cover update. After every brush stroke, all 16,384 cells are predicted again, one selector switches the overlays, and our target is a repaint within 500 milliseconds. Liam, over to you.]

== US-02: Site Probe
#grid(columns: (1fr, 1fr), gutter: 1em,
  text(size: 0.8em)[
    _As a student, I want to probe a cell and get class probabilities and a plain explanation._ \ #text(size: 0.85em, fill: luma(110))[Priority: High · Objective 3]

    *Functionality:* predicted type + all 7 probabilities (sum 100%) + sensitivity bar per input.

    *Usability:* training range under every field; out-of-range values get a written warning.

    *Performance:* single prediction within *100 ms* (proposed target).
  ],
  align(center, shot("uipictures/siteprobe.png", height: 10.5em)),
)
#speaker-note[Liam (0:33). US-02 is the Site Probe. A student clicks a cell or types terrain values and gets the predicted type, the probability of all seven classes, and a sensitivity bar for each input. Every field shows its training range, and out-of-range values get a written warning, so you know when you are asking about land the model never saw. The target is under 100 milliseconds per prediction. Zeki will cover the Model Report.]

== US-03: Model Report
#grid(columns: (1fr, 1fr), gutter: 1em,
  text(size: 0.8em)[
    _As an instructor, I want to see how the model was built and how well it works, to judge trust._ \ #text(size: 0.85em, fill: luma(110))[Priority: High · Objective 2, 4]

    *Functionality:* lists dataset, features used and excluded, the 5 models, metrics and limits; every number matches #raw("model_card.json").

    *Usability:* one click from the top navigation; per-class results and class balance beside overall scores.

    *Performance:* tables shown within *2 s* on broadband (proposed target).
  ],
  align(center, shot("uipictures/model.png", height: 10.5em)),
)
#speaker-note[Zeki (0:20). US-03 is for instructors. The Model Report lists the dataset, the features, the five models compared, per-class results and the limitations, and every number must match the model card. It is one click away and should load in under two seconds. Back to Dan.]

== US-04: Walk mode
#grid(columns: (1fr, 1fr), gutter: 1em,
  text(size: 0.8em)[
    _As a curious user, I want to walk through my valley at ground level to see the predicted vegetation._ \ #text(size: 0.85em, fill: luma(110))[Priority: Medium · Objective 5]

    *Functionality:* plants drawn from each cell's predicted class; low-trust cells show sparse grey plants; panel shows cover and confidence underfoot.

    *Usability:* controls on screen (W A S D, Shift, E to probe, Esc) and an exit button.

    *Performance:* at least *30 fps* over 5 min on the weakest team laptop (proposed target).
  ],
  align(center, shot("uipictures/walkmode.png", height: 10.5em)),
)
#speaker-note[Dan (0:26). US-04 is walk mode. You walk through your own valley at ground level, and every plant comes from the predicted class of the cell it stands on. Low-trust cells show sparse grey plants, so uncertainty is visible even here. The controls are on screen, and the target is 30 frames per second on our weakest laptop.]

== US-05: Herd simulation
#grid(columns: (1fr, 1fr), gutter: 1em,
  text(size: 0.8em)[
    _As a student, I want to release herbivores and predators and see a score, to learn how land supports animals._ \ #text(size: 0.85em, fill: luma(110))[Priority: Medium · Objective 5]

    *Functionality:* herbivores graze predicted vegetation, predators hunt; rewilding score 0–100 and population chart update every tick.

    *Usability:* Run, Step, Reset and speed controls; rules tables labeled as assumptions, not model output.

    *Performance:* one tick under *50 ms* at 2× with 900 herbivores + 100 predators (proposed target).
  ],
  align(center, shot("uipictures/zterrainpic.png", height: 10.5em)),
)
#speaker-note[Dan (0:18). US-05 is the herd simulation. Herbivores graze the predicted vegetation, predators hunt them, and a rewilding score from 0 to 100 updates every tick. The rules are clearly labeled as assumptions, not model output. Liam will now present our planning.]

= Project Planning
#speaker-note[Liam (0:04). Thank you, Dan. Now let's move to project planning.]

== Schedule: Gantt chart
#let on = table.cell(fill: forest.lighten(20%))[]
#let off = table.cell(fill: luma(235))[]
#text(size: 0.68em, table(columns: (auto, 1fr, auto, auto, auto, 4em, 4em),
  head[ID][Activity][Owner][Duration][Pred.][W1][W2],
  [A1], [Kickoff, role split, shared feature contract], [All], [2 days], [–], on, off,
  [A2], [ML pipeline: data, features, models, evaluation, export], [Role 3], [1.5 wks], [A1], on, off,
  [A3], [3D world: terrain, brushes, overlays, walk mode], [Role 1], [1 wk], [A1], on, off,
  [A4], [App & simulation: shell, Worker, Site Probe, herd sim], [Role 2], [1 wk], [A1], on, off,
  [A5], [Integration, refactoring, cleanup], [All], [4 days], [A2–A4], on, off,
  [A6], [Model freeze (locked test set evaluated once)], [Role 3], [2 days], [A5], on, off,
  [A7], [Model & dataset cards, limitations, final wording], [All], [1 wk], [A5], on, off,
  [A8], [Deployment, demo video, defense prep], [All], [2 wks], [A6, A7], on, on,
))
#text(size: 0.7em)[*Milestones:* M1 Nov 14 core pieces committed · M2 Nov 18 integrated code merged (PR \#4) · M3 Nov 25 model frozen. W1 = Nov 12–18, W2 = Nov 19–25. A1–A5 match the repo history (36 commits).]
#speaker-note[Liam (0:36). Our schedule starts on November 12 and runs two weeks. After a two-day kickoff, the three roles build in parallel, then we integrate. Activities A1 to A5 are done and match our 36 commits; the model freeze, the cards and deployment are planned. The model is frozen before the final cards, so the test set is used only once. Our milestones are core pieces on November 14, merged code on November 18, and a frozen model on November 25.]

== Work Breakdown Structure
#grid(columns: (1.2fr, 1fr), gutter: 1em,
  image("assets/wbs.png", width: 100%),
  text(size: 0.72em, table(columns: (auto, 1fr),
    head[WBS][Assigned member],
    [1.1], [All members],
    [1.2], [Ezekiel Viray (Role 3)],
    [1.3], [Ezekiel Viray (Role 3)],
    [1.4], [Dan Rev Paco (Role 1)],
    [1.5], [Liam Jan De Roxas (Role 2)],
    [1.6], [All members],
    [1.7], [All members (planned)],
  )),
)
#speaker-note[Liam (0:20). The work breakdown structure has seven packages. Zeki owns the machine learning work, Dan owns the 3D world, and I own the app and simulation. Planning, integration and release are shared by all of us. Zeki will cover resources, risks and the budget.]

== Resources & histogram
#grid(columns: (1fr, 1.3fr), gutter: 1em,
  text(size: 0.72em)[
    *Resources:* 3 students · 3 own laptops · free tools (Node, pnpm, TypeScript, Svelte, three.js, Hono, GitHub) · Covertype (CC BY 4.0) · Cloudflare free plan · own internet.

    #v(0.3em)
    *Reading the histogram*
    - *W1 (Nov 12–18) = the whole build*: 1 week of development, 15 person-days, full capacity, no slack
    - *W2–W6 are not development*: model freeze, cards, deployment, demo video, defense
    - Total *42 of 90* person-days (47%); W5–W6 kept as reserve
  ],
  image("assets/histogram.png", width: 100%),
)
#speaker-note[Zeki (0:42). Thank you, Liam. Our resources are three students, our own laptops, free tools, the Covertype dataset and the Cloudflare free plan. The histogram shows demand against a capacity of 15 person-days a week. All of the development happened in week 1, using the full capacity of all three members, which is typical of Big Bang. Weeks 2 to 6 are not development: they cover the model freeze, the cards, deployment, the demo and this defense. In total we plan 42 of 90 person-days, with weeks 5 and 6 in reserve.]

= Risks & Budget
#speaker-note[Zeki (0:03). Next, the risks and the budget.]

== Risk register
#text(size: 0.66em, table(columns: (1.3fr, auto, auto, auto, auto, 2fr),
  head[Risk][P][I][Score][Owner][Mitigation],
  table.cell(fill: rgb("#fde7c8"))[*R1* Scope grows (no requirements phase)], [4], [3], [*12*], [Team], [Written cut order; optional features only after core passes],
  [*R2* Parts don't fit at integration], [3], [4], [*12*], [Role 3], [One shared terrain-to-input function; integrate early],
  [*R3* Test set misused after seeing results], [2], [5], [10], [Role 3], [Locked test set, evaluate once after freeze, tag model],
  [*R4* Too slow on weak laptops], [3], [3], [9], [Role 1], [Quality settings, fps warning, test on weakest laptop],
  [*R5* Deployment issues / cloud charges], [3], [3], [9], [Role 2], [Free plan, unique rate-limit namespace, group approval],
  [*R6* Predictions taken as real advice], [2], [4], [8], [Role 2], [Notice on every page, published limits, low-trust cells],
  [*R7* A member unavailable], [3], [4], [*12*], [Team], [Current role notes and commits; reserve weeks W5–W6],
))
#text(size: 0.7em)[Score = P × I (1–5 scales). *Top risk R1*: Big Bang has no requirements gate, and features D14–D21 were already added after the first plan.]
#speaker-note[Zeki (0:34). We scored seven risks as probability times impact. Three tie at 12, and we rank scope growth first, because Big Bang has no requirements phase to stop new ideas, and we already added a second round of features. Our answer is the written cut order. Integration problems are handled by the shared feature contract, and an unavailable member by keeping role notes and commits current. Every risk has an owner that matches the WBS.]

== Estimated budget
#grid(columns: (1.4fr, 1fr), gutter: 1em,
  text(size: 0.66em, table(columns: (1fr, auto, auto, auto, auto),
    align: (left, right, left, right, right),
    head[Item][Qty][Unit][Unit ₱][Subtotal ₱],
    [Developer labor (notional)], [7], [person-day], [1,000], [7,000],
    [Internet (shared)], [2], [member-month], [400], [800],
    [Laptops (owned)], [3], [unit], [0], [0],
    [Software (open source)], [1], [lot], [0], [0],
    [Cloudflare (free plan)], [1.5], [month], [0], [0],
    [Transportation], [7], [round trip], [150], [1,050],
    [Printing], [1], [copy], [30], [30],
    table.cell(colspan: 4)[*Direct cost subtotal*], [*8,880*],
    table.cell(colspan: 4)[Contingency (10%)], [888],
    table.cell(colspan: 4, fill: forest.lighten(80%))[*Total estimated budget*], table.cell(fill: forest.lighten(80%))[*9,768*],
  )),
  text(size: 0.75em)[
    - Subtotal = Qty × Unit cost
    - Labor is unpaid student time, valued only to show the effort
    - Free tools and hosting, laptops already owned
    - *Cash cost without labor: ₱2,768*
    - All figures are estimates, not quotes
  ],
)
#speaker-note[Zeki (0:26). Each budget subtotal is quantity times unit cost. Most of it is notional labor: seven person-days at 1,000 pesos. Software and hosting are free, and the laptops are ours. With internet, transportation, printing and a 10 percent contingency, the total is 9,768 pesos, and the real cash cost is only 2,768. Dan will now wrap up.]

== Conclusion
- *Feasible:* a working prototype in 7 days, free tools, low cash cost.
- *Benefits:* change terrain and see probabilities, confidence and low-trust warnings; inspectable model; no personal data.
- *Limits:* 4 areas of one forest, terrain only; leave-one-area-out macro-F1 *0.385* vs *0.355* for a simple elevation rule; rare classes predicted poorly.
- *Next:* freeze the model and evaluate once · deploy to Cloudflare · demo video · hand checks (pointer lock, 30 fps).
#speaker-note[Dan (0:37). Thank you, Zeki. To conclude: Project Graze is feasible, and a working prototype already exists, built in seven days with free tools. We are also honest about its limits: on unseen areas, our model scores a macro-F1 of 0.385 against 0.355 for a simple elevation rule, and rare cover types are predicted poorly. That is why the app shows confidence and low-trust warnings next to every prediction. Next, we freeze the model, deploy to Cloudflare and record the demo video.]

#focus-slide[Thank you! \ Questions? #speaker-note[Dan (0:05). Thank you for listening. We are happy to answer your questions.]]
