# Project Graze: presentation script

About 10:05 of speaking at roughly 130 words per minute, followed by 2–5 minutes of Q&A. Slide numbers are PDF pages of `slides.pdf` (the title slide is 1, and section dividers count). The same text is in each slide's speaker notes, so it also shows in a presenter view such as pdfpc.

Per speaker: Dan 3:46 · Zeki 3:16 · Liam 3:03.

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

## Script

### Slide 1: Title
**Dan** · 0:19

Good morning, Ma'am, and good morning, everyone. We are Team Graze from BSCS 3IS1. I'm Dan Rev Paco, and with me are Zeki Viray and Liam De Roxas. Today we will present Project Graze: a rewilding sandbox powered by a terrain-to-habitat classifier.

### Slide 2: Overview & Objectives (section divider)
**Dan** · 0:04

Let's start with the problem we wanted to solve.

### Slide 3: The problem
**Dan** · 0:47

Terrain and vegetation are closely linked: elevation, slope, the direction a slope faces and the distance to water all decide which trees can grow. But students usually learn this from static maps and tables that show one fixed answer, so you can't ask "what if I change the land?" GIS tools can, but they are built for professionals. And machine learning is often shown as one accuracy number, with no sense of how sure the model is, so learners take predictions as fact. We wanted a small, free tool where you change the land, watch a model respond, and see its limits.

### Slide 4: Our solution: Project Graze
**Dan** · 0:42

That tool is Project Graze. You sculpt a 128 by 128 valley in 3D, each cell 30 by 30 meters. A classifier trained on the Covertype dataset, 581,012 cells from a Colorado forest, predicts the forest cover of every cell after every edit. It runs in the browser, so there is no server cost and no personal data. Around it we built a Site Probe, a walk mode, a herd simulation, and pages that explain the model and its limits. Zeki will now walk us through our users, scope and objectives.

### Slide 5: Users & scope
**Zeki** · 0:42

Thank you, Dan. Our users are students in machine learning or environmental science, instructors and reviewers, and curious learners. On the left is what we deliver: the 3D sandbox, the browser classifier with its overlays, the probe and simulation pages, and save and share. On the right is what we left out on purpose: real land-use decisions, regions outside the training areas, accounts and personal data, and native apps. We drew this line early, because the biggest danger of a tool like this is treating a classroom prediction as real advice.

### Slide 6: Objectives
**Zeki** · 0:30

Our general objective is a browser-based sandbox that predicts forest cover from terrain and shows its predictions, uncertainty and limits honestly. The five specific objectives map to the app: the sandbox; comparing five models with a selection rule written before seeing results; the Site Probe; the report pages; and walk mode with the herd simulation. Liam will now explain how we organized the work.

### Slide 7: Process Model & User Stories (section divider)
**Liam** · 0:06

Thank you, Zeki. Let's look at our process model and our user stories.

### Slide 8: Big Bang Model
**Liam** · 0:44

We used the Big Bang Model: no formal requirements, design or testing phases. We build first, let the requirements take shape, and then join everything into one product. It fits Graze for four reasons. We are three people on a short timeline, and the code was written in seven days, November 12 to 18. There is no outside client to sign off a fixed spec. Features like walk mode and the herd simulation were experiments, so we built them and kept what worked. And our three roles are separate modules we could build in parallel.

### Slide 9: Managing the Big Bang risks
**Liam** · 0:39

Big Bang has known costs: scope can grow, and parts built separately may not fit. We controlled that with one shared feature contract, so the world, the app and the training code all turn terrain into model inputs with the same function; role notes with a cut order; pull requests for every merge; and 185 automated tests in place of a testing phase. The table shows how the work actually flowed, from kickoff to the planned release. Dan will now present our first user story.

### Slide 10: US-01: Sculpt & predict
**Dan** · 0:27

Each of our five user stories has functionality, usability and performance criteria. US-01 is the core: as a student, I want to sculpt the terrain and see the predicted cover update. After every brush stroke, all 16,384 cells are predicted again, one selector switches the overlays, and our target is a repaint within 500 milliseconds. Liam, over to you.

### Slide 11: US-02: Site Probe
**Liam** · 0:33

US-02 is the Site Probe. A student clicks a cell or types terrain values and gets the predicted type, the probability of all seven classes, and a sensitivity bar for each input. Every field shows its training range, and out-of-range values get a written warning, so you know when you are asking about land the model never saw. The target is under 100 milliseconds per prediction. Zeki will cover the Model Report.

### Slide 12: US-03: Model Report
**Zeki** · 0:20

US-03 is for instructors. The Model Report lists the dataset, the features, the five models compared, per-class results and the limitations, and every number must match the model card. It is one click away and should load in under two seconds. Back to Dan.

### Slide 13: US-04: Walk mode
**Dan** · 0:26

US-04 is walk mode. You walk through your own valley at ground level, and every plant comes from the predicted class of the cell it stands on. Low-trust cells show sparse grey plants, so uncertainty is visible even here. The controls are on screen, and the target is 30 frames per second on our weakest laptop.

### Slide 14: US-05: Herd simulation
**Dan** · 0:18

US-05 is the herd simulation. Herbivores graze the predicted vegetation, predators hunt them, and a rewilding score from 0 to 100 updates every tick. The rules are clearly labeled as assumptions, not model output. Liam will now present our planning.

### Slide 15: Project Planning (section divider)
**Liam** · 0:04

Thank you, Dan. Now let's move to project planning.

### Slide 16: Schedule: Gantt chart
**Liam** · 0:36

Our schedule starts on November 12 and runs two weeks. After a two-day kickoff, the three roles build in parallel, then we integrate. Activities A1 to A5 are done and match our 36 commits; the model freeze, the cards and deployment are planned. The model is frozen before the final cards, so the test set is used only once. Our milestones are core pieces on November 14, merged code on November 18, and a frozen model on November 25.

### Slide 17: Work Breakdown Structure
**Liam** · 0:20

The work breakdown structure has seven packages. Zeki owns the machine learning work, Dan owns the 3D world, and I own the app and simulation. Planning, integration and release are shared by all of us. Zeki will cover resources, risks and the budget.

### Slide 18: Resources & histogram
**Zeki** · 0:42

Thank you, Liam. Our resources are three students, our own laptops, free tools, the Covertype dataset and the Cloudflare free plan. The histogram shows demand against a capacity of 15 person-days a week. All of the development happened in week 1, using the full capacity of all three members, which is typical of Big Bang. Weeks 2 to 6 are not development: they cover the model freeze, the cards, deployment, the demo and this defense. In total we plan 42 of 90 person-days, with weeks 5 and 6 in reserve.

### Slide 19: Risks & Budget (section divider)
**Zeki** · 0:03

Next, the risks and the budget.

### Slide 20: Risk register
**Zeki** · 0:34

We scored seven risks as probability times impact. Three tie at 12, and we rank scope growth first, because Big Bang has no requirements phase to stop new ideas, and we already added a second round of features. Our answer is the written cut order. Integration problems are handled by the shared feature contract, and an unavailable member by keeping role notes and commits current. Every risk has an owner that matches the WBS.

### Slide 21: Estimated budget
**Zeki** · 0:26

Each budget subtotal is quantity times unit cost. Most of it is notional labor: seven person-days at 1,000 pesos. Software and hosting are free, and the laptops are ours. With internet, transportation, printing and a 10 percent contingency, the total is 9,768 pesos, and the real cash cost is only 2,768. Dan will now wrap up.

### Slide 22: Conclusion
**Dan** · 0:37

Thank you, Zeki. To conclude: Project Graze is feasible, and a working prototype already exists, built in seven days with free tools. We are also honest about its limits: on unseen areas, our model scores a macro-F1 of 0.385 against 0.355 for a simple elevation rule, and rare cover types are predicted poorly. That is why the app shows confidence and low-trust warnings next to every prediction. Next, we freeze the model, deploy to Cloudflare and record the demo video.

### Slide 23: Thank you / Questions
**Dan** · 0:05

Thank you for listening. We are happy to answer your questions.
