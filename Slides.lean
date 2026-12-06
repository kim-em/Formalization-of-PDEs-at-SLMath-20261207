import VersoSlides
import Verso.Doc.Concrete
import Verso.Doc.Elab
import Evidence
import Animation

open VersoSlides
open Verso Doc Elab

@[directive]
public meta def footer : Elab.DirectiveExpanderOf Unit
  | (), stxs => do
  let contents ← stxs.mapM elabBlock
  ``(Block.other (VersoSlides.BlockExt.wrap #[("class", "slide-footer")]) #[$contents,*])

#doc (Slides) "Tau Ceti and Formal Commons" =>

# Tau Ceti and Formal Commons

%%%
state := "title"
%%%

:::class "speaker"
*Kim Morrison*
:::

Lean FRO

:::notes
Collectively, we're going to formalize all of mathematics.

Quite soon! This will be the foundation for rapid progress in mathematics in many directions.

Let's build the foundation well.
:::

# Autoformalization, 2021 to today

{image "static/images/timeline.svg"}[Autoformalization milestones, 2021 to today]

:::notes
Adam Topaz's timeline makes the change in scale visible. The later examples include formalizations of existing mathematics, library releases, and claimed new results. A release date marks the public artifact.
:::

# AIs and formalization in the research loop

{animation "editor-demo.html"}[An editor in which a newly typed claim, that the solution also conserves helicity, is formalized and checked in Lean]

:::notes
A mock-up, but both theorems are real. Tau Ceti has conservation of energy for Hˢ solutions of the 3D Euler equations ([PR #53002](https://github.com/TauCetiProject/TauCeti/pull/53002)), and conservation of helicity arrived as a separate PR ([PR #53746](https://github.com/TauCetiProject/TauCeti/pull/53746)). The panel shows its statement, `TauCeti.IsEulerHsSolution.integral_inner_eq_of_vorticity_eq`.

The animation restarts each time this slide is shown. The PDF shows one frame, while the proof is being written, linked to this slide in the online deck.
:::

# Mathematics is about to look very different.

%%%
state := "dense"
%%%

There will be:
* essentially autonomous AI researchers, delivering astonishing and sometimes inscrutable conjectures, definitions, and theorems.
  * we'll immediately know that the theorems are *true* because they'll come with Lean proofs
* individuals and teams working in close collaboration with AIs, both developing new mathematics, and deciphering and understanding AI artefacts
  * Lean enables rapid pruning of proof attempts
* mathematicians digesting and understanding and explaining the most important mathematics, enabling *human understanding*
* collaborations building formal libraries, ensuring that everyone can build on common foundations, in a common language
  * we shouldn't need the resources of a frontier lab to "formalize all the prerequisites along the way"
* institutes and organizations that provide hosting, tooling, engineering support
  * the [Lean FRO](https://lean-lang.org/fro/), the [Mathlib Initiative](https://mathlib-initiative.org/), [ICARM](https://icarm.io/about/), and [Formal Commons](https://mathlib-initiative.org/roadmap/#d4.-ai-integration)

# Libraries and milestone projects

:::table +colHeaders +rowHeaders +headerSep
*
  *  
  * A milestone project
  * A library
*
  * Goal
  * race to a single theorem
  * build what everyone needs
*
  * Definitions
  * whatever it takes
  * the right ones, in the right generality
*
  * Standards
  * the team’s own
  * shared conventions; changes reviewed by maintainers
*
  * *Maintenance*
  * finished/abandoned when the theorem compiles
  * *never finished:* kept working through every Lean release and refactor
*
  * Afterwards
  * frozen: perfectoid spaces and the Liquid Tensor Experiment are still Lean 3
  * Mathlib: 2.35M lines, 958 contributors, still growing
:::

:::class "big-result"
Libraries of formal mathematics are what make everything else possible.
:::

# Libraries today:

%%%
state := "dense"
%%%

* [Mathlib](https://mathlib.org/)
  * a beautiful human curated library, digesting and perfecting mathematics, and developing formalization expertise
* [CSLib](https://github.com/leanprover/cslib), [PhysLib](https://github.com/leanprover-community/physlib), [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures), [ArkLib](https://github.com/Verified-zkEVM/ArkLib), [Hex](https://github.com/leanprover/hex), ...
* [Tau Ceti](https://taucetiproject.org/)
  * looks like Mathlib, but with full use of AI
  * a "universal library", that everyone will depend on
  * always defers to Mathlib, but _much_ faster
* [formal-papers](https://github.com/google-deepmind/formal-papers)
  * Deepmind's library released 2 days ago, depends on Tau Ceti, supports formalization of 24,000 arXiv papers
* [Stacks](https://axiommath.ai/research/the-stacks-project-formalized/) and [CFSG](https://axiommath.ai/research/the-enormous-theorem-formalized/)
  * Axiom's recent libraries ([CFSG uses Tau Ceti](https://github.com/AxiomMath/CFSG/blob/main/lakefile.toml), [Stacks only uses Mathlib](https://github.com/AxiomMath/Stacks/blob/main/lakefile.toml))
* [> 150](https://taucetiproject.org/growth.html#dependents) downstream repositories depend on Tau Ceti: expect 1,000s soon.

# Tau Ceti

::::hstack
[{image "static/images/tauceti-growth.png"}[Chart of Tau Ceti's lines of Lean from June 3 to December 5, reaching 14,380,793.]](https://taucetiproject.org/growth.html#loc)

:::vstack
Today at 14,000,000 lines of code, 6x the size of Mathlib, and adding "another Mathlib" *every week*.

We think we can grow even faster: the backend systems are now whirring along, and we can pour in more inference.
:::
::::

# [Anyone can contribute](https://taucetiproject.org/contribute.html):

> /goal Please formalize X in Tau Ceti.

is usually enough! Your agent will work out how to read the contribution guides, read the roadmaps, open PRs, and respond to review.

You can also just [run your agent](https://taucetiproject.org/contribute/worker.html) against all of our roadmaps:

```code bash
uv tool install git+https://github.com/TauCetiProject/TauCetiWorker
tauceti work --loop
```

or use `tauceti work --loop --roadmap-only HeegaardFloer` to work on a [particular subject](https://github.com/TauCetiProject/TauCetiRoadmap/tree/main/TauCetiRoadmap/HeegaardFloer).

# How does Tau Ceti work?

{image "static/images/tauceti-flow.svg"}[How the pieces of Tau Ceti fit together]

:::footer
Adapted from [Jane Shi, Fields Institute, November 16, 2026](https://taucetiproject.org/blog/2026-12-06-jane-shis-slides-from-the-fields-institute/).
:::

# How does Tau Ceti work?

:::class "flow-focus flow-focus-roadmaps"
{image "static/images/tauceti-flow.svg"}[How the pieces of Tau Ceti fit together]
:::

* [roadmaps](https://taucetiproject.org/structure.html): the mathematical topics we want in the library, and specify the path: major definitions and theorems, prescribe the level of generality, advise on the sources to follow

:::footer
Adapted from [Jane Shi, Fields Institute, November 16, 2026](https://taucetiproject.org/blog/2026-12-06-jane-shis-slides-from-the-fields-institute/).
:::

# How does Tau Ceti work?

:::class "flow-focus flow-focus-rubrics"
{image "static/images/tauceti-flow.svg"}[How the pieces of Tau Ceti fit together]
:::

* [review rubrics](https://github.com/TauCetiProject/TauCetiReview/tree/main/rubrics): what should the AI reviewers be checking for?

:::footer
Adapted from [Jane Shi, Fields Institute, November 16, 2026](https://taucetiproject.org/blog/2026-12-06-jane-shis-slides-from-the-fields-institute/).
:::

# How does Tau Ceti work?

:::class "flow-focus flow-focus-pr"
{image "static/images/tauceti-flow.svg"}[How the pieces of Tau Ceti fit together]
:::

* pull requests: can be made by anyone, with any mix of human and AI input
  * most PRs are just the `tauceti work --loop` agents, but we also have many made by `/goal Formalize X` sessions, and refactoring PRs written by AIs following human instructions

:::footer
Adapted from [Jane Shi, Fields Institute, November 16, 2026](https://taucetiproject.org/blog/2026-12-06-jane-shis-slides-from-the-fields-institute/).
:::

# How does Tau Ceti work?

:::class "flow-focus flow-focus-review"
{image "static/images/tauceti-flow.svg"}[How the pieces of Tau Ceti fit together]
:::

* automated adversarial review: if the reviews and CI are green, the PR is automatically merged (`tauceti work` runs reviews as well!)

:::footer
Adapted from [Jane Shi, Fields Institute, November 16, 2026](https://taucetiproject.org/blog/2026-12-06-jane-shis-slides-from-the-fields-institute/).
:::

# How does Tau Ceti work?

:::class "flow-focus flow-focus-queue"
{image "static/images/tauceti-flow.svg"}[How the pieces of Tau Ceti fit together]
:::

* [custom merge queue](https://github.com/TauCetiProject/TauCetiWorker/blob/main/docs/queue/controller.md): supporting 100s of PRs an hour, with AI repair and conflict resolution

:::footer
Adapted from [Jane Shi, Fields Institute, November 16, 2026](https://taucetiproject.org/blog/2026-12-06-jane-shis-slides-from-the-fields-institute/).
:::

# How does Tau Ceti work?

:::class "flow-focus flow-focus-library"
{image "static/images/tauceti-flow.svg"}[How the pieces of Tau Ceti fit together]
:::

* documentation, visualization, and post-merge auditing

:::footer
Adapted from [Jane Shi, Fields Institute, November 16, 2026](https://taucetiproject.org/blog/2026-12-06-jane-shis-slides-from-the-fields-institute/).
:::

# One theorem, from roadmap to merge

:::class "big-result"
Singular homology of the classifying space computes group homology: Hₙ(BG; k) ≅ Hₙ(G; k)
:::

:::::hstack
::::vstack
1. The {evidence "roadmap" "https://github.com/TauCetiProject/TauCetiRoadmap/blob/62bd4f95f6af72f9cc55b659bdf7c0b137399bdb/TauCetiRoadmap/ClassifyingSpaces/README.md#stage-4-group-homology-and-cohomology"}[roadmap] asks for group homology via BG.
2. A reviewer's {evidence "warsaw-circle" "https://github.com/TauCetiProject/TauCetiRoadmap/pull/437#pullrequestreview-5280459829"}[Warsaw circle] example catches a missing CW hypothesis.
3. Claude opens {evidence "implementation" "https://github.com/TauCetiProject/TauCeti/pull/20480"}[PR #20480]: 758 lines, following Brown.
::::

::::vstack
4. {evidence "codex-review" "https://github.com/TauCetiProject/TauCeti/pull/20480#issuecomment-6374918040"}[Codex] and {evidence "claude-review" "https://github.com/TauCetiProject/TauCeti/pull/20480#issuecomment-6374956629"}[Claude] reviews request changes.
5. The author agent {evidence "fix-and-contests" "https://github.com/TauCetiProject/TauCeti/pull/20480#discussion_r4364407807"}[fixes one, contests two].
6. {evidence "approval" "https://github.com/TauCetiProject/TauCeti/pull/20480#issuecomment-6376786167"}[All ten rubrics approve]; {evidence "merge" "https://github.com/TauCetiProject/TauCeti/pull/20480#issuecomment-6380565222"}[merged] ten hours after opening.
7. The {evidence "declaration" "https://github.com/TauCetiProject/TauCeti/blob/e37f123426b241675bca4daac8be3e7e2deb8c8e/TauCeti/AlgebraicTopology/ClassifyingSpace/Homology.lean#L49-L60"}[Lean declaration] uses Mathlib’s group homology.
::::
:::::

:::notes
Adam Topaz uses this example to show how a high-level roadmap becomes a specific contribution. Milnor's classifying space lets us compare singular homology to group homology with trivial coefficients. The PR follows Brown's _Cohomology of Groups_, §II.4.

Two people ran the initial AI reviews, one with Codex and one with Claude. On one API design thread the author’s agent made the simplex-lifting result public and contested two other proposed changes. All ten rubrics approved the final revision. Staging passed and the PR landed about ten hours after it opened.

[Original roadmap, item 17](https://github.com/TauCetiProject/TauCetiRoadmap/blob/62bd4f95f6af72f9cc55b659bdf7c0b137399bdb/TauCetiRoadmap/ClassifyingSpaces/README.md#L238-L243) · [PR #20480](https://github.com/TauCetiProject/TauCeti/pull/20480) · [Adam's slide](https://formal-commons-talk.pages.dev/#/step-25)

[Codex review](https://github.com/TauCetiProject/TauCeti/pull/20480#issuecomment-6374918040) · [Claude review](https://github.com/TauCetiProject/TauCeti/pull/20480#issuecomment-6374956629) · [Fix and contests](https://github.com/TauCetiProject/TauCeti/pull/20480#discussion_r4364407807) · [Final scoreboard](https://github.com/TauCetiProject/TauCeti/pull/20480#issuecomment-6376786167) · [Merge receipt](https://github.com/TauCetiProject/TauCeti/pull/20480#issuecomment-6380565222)
:::

# Some quality metrics

{image "static/images/quality-metrics.svg"}[Quality metrics]

:::footer
[Rémy Degenne and Kim Morrison](https://github.com/RemyDegenne/lean-quality-indicators) used AI judges on random samples from pinned snapshots. Whiskers show 95% intervals. \*Definitions use the Opus 5.5 judge.
:::

:::notes
Rémy Degenne and Kim Morrison used random samples from pinned revisions. These are AI-judge flag rates with 95% intervals. They describe local properties of the sampled code. Agreement with expert human judges remains an open question.
:::

# So many technical details...

* What do roadmaps look like? [How to write new ones?](https://taucetiproject.org/contribute/write-roadmap.html) [AI reviewers for roadmaps](https://taucetiproject.org/contribute/review-roadmaps.html).
* [Review scoreboards](https://github.com/TauCetiProject/TauCetiReview/blob/main/REVIEWING.md#what-it-does), [claims](https://github.com/TauCetiProject/TauCetiRoadmap#coordinating-work-intentions-and-claims), efficiency (or otherwise!) of rubrics
* Efficient CI, using [`lake cache`](https://github.com/TauCetiProject/TauCeti/blob/main/docs/cache-infrastructure.md), the [`self-tested` label](https://github.com/TauCetiProject/TauCeti#changing-labels-by-comment)
* The [`tauceti` worker tool](https://github.com/TauCetiProject/TauCetiWorker#what-a-round-does), with an automated waterfall of repair/review/authoring phases, highly customisable for different inference backends, pacing, targets, and custom prompting.
* [Multiple forges](https://github.com/TauCetiProject/TauCetiWorker/blob/main/docs/queue/mixed-sources.md) (Github + our own forgejo), to avoid Github API limitations
* [Merge queue](https://github.com/TauCetiProject/TauCetiWorker/blob/main/docs/queue/controller.md) (staging batches, AI fixes rebase conflicts and build errors)
* [Security audits](https://github.com/TauCetiProject/TauCeti/blob/main/docs/security-audit.md), and [`main-YYYY-MM-DD` and `v4.X.Y` tagged releases](https://github.com/TauCetiProject/TauCeti/blob/main/docs/toolchain-tags.md)
* [Progress reporting](https://github.com/TauCetiProject/TauCetiProgress)
* [Visualization](https://taucetiproject.org/atlas/)

# Governance

* We're run by a [scientific advisory board](https://taucetiproject.org/people.html), consisting of:
  * David Roe (MIT)
  * Chris Birkbeck (East Anglia)
  * Kevin Buzzard (Imperial)
  * Leonardo de Moura (Lean FRO)
  * Johan Commelin (Mathlib Initiative)
* Incubated by the [Lean FRO](https://lean-lang.org/fro/) (which is funding all the CI infrastructure) and the [Mathlib Initiative](https://mathlib-initiative.org/).
* You can become a roadmap reviewer just by contributing a few new roadmaps, and then asking for permission to approve others' roadmaps: we would love more help here.

# Where does the inference come from?

* crowdsourcing: anyone can contribute
  * use a subscription Claude/Codex/Antigravity account
  * you can target your favourite topics
  * a `--pace` flag lets you run through any expiring credits at the end of week
* [big contributors](https://taucetiproject.org/people.html#cum-merges): you know who you are! (some people with lots of tokens)
* an [Anthropic AI for Science grant](https://taucetiproject.org/blog/2026-10-30-an-anthropic-grant-for-tau-ceti/) ($3m), which the Tau Ceti scientific advisory board is deploying for priority projects
* what does a review cost? One review runs ten rubrics, one model call each: [5 minutes and $3.44](https://github.com/TauCetiProject/TauCeti/pull/34785) (Jane Shi's measurement)

# Formal Frontier — the Mathlib Initiative's formalization project

{image "static/images/frontier-graph.svg"}[Formal Frontier library dependencies on October 29, 2026]

:::footer
October 29, 2026. An arrow points from a pinned dependency to the library that uses it. Teal traces eight libraries. Eleven libraries with only Mathlib dependencies are omitted.
:::

# What next?

%%%
backgroundColor := "#0073A3"
%%%

[Formal Commons](https://icarm.io/events/2026/formal-commons/)

:::notes
start talking about [Formal Commons](https://icarm.io/events/2026/formal-commons/)
:::

# How the Formal Commons works

{image "static/images/fc-workflow.svg"}[How the Formal Commons works]

:::notes
The field workshops start with mathematicians, who map out a subject's key sources, constructions, and results. Field guides give agents a specification for building theory libraries. The direction of the arrows at right is the movement of reusable mathematics upstream. Dependencies run the other way: all the libraries build on Mathlib. Mathlib maintainers retain discretion over what they accept. The Formal Commons is intended to maintain these libraries continuously.
:::

# Governance

:::::hstack
::::vstack
*Mathlib has the Mathlib Initiative*

Since July 2025, a funded nonprofit initiative has supported Mathlib with review, infrastructure, documentation, and community work.
::::

::::vstack
*Formal Commons will use the same model*

A funded organization can sustain the library, engineering, infrastructure, and outreach. Field workshops bring in specialists from across mathematics.
::::
:::::

:::footer
[Mathlib Initiative](https://mathlib-initiative.org/) · [Formal Commons workshop](https://icarm.io/events/2026/formal-commons/)
:::

:::notes
The governance model is a proposal. Supporting a library takes sustained staff and infrastructure as well as contributors. The workshops are a route for researchers beyond the formal mathematics community to help shape the library.
:::

# It has already started

{image "static/images/fc-pilots.svg"}[It has already started]

:::class "big-result"
Formal Commons draws on the work of both projects.
:::

:::notes
Formal Frontier has a pipeline from sources to theory libraries that build on one another. Tau Ceti brings a coherent library, human-curated roadmaps, and public review rubrics. The next step is to bring in more specialists to choose what to formalize, review the mathematical content, and govern the result.

[ICARM workshop description](https://icarm.io/events/2026/formal-commons/) · [Mathlib Initiative roadmap](https://mathlib-initiative.org/roadmap/#d4.-ai-integration)
:::

# The long term

- *Community ownership.* Mathematicians govern a library open to everyone.
- *Sustained support.* A funded organization maintains and supports the project.
- *Continuous maintenance.* Keep pace with Lean and Mathlib releases and improve definitions as the library grows.
- *Current mathematics.* Make it possible for researchers to add new results as they work.

:::class "big-result"
A comprehensive library mathematicians own and can build on.
:::

:::notes
The objective is a coherent library that keeps working after the initial wave of formalization. As material matures, it can move into the Formal Commons core or into Mathlib. Maintenance includes keeping up with new mathematics as well as with software releases.
:::

# What you can do now

:::class "big-result"
Support library building in formal mathematics.
:::

- *Give library work credit* when you hire, review, or advise.
- *Bring your field* to a workshop and help map its major sources, results, and constructions.
- *Check the mathematics* in Lean definitions and theorem statements in your area.
- *Meet the community* at workshops and on [Lean Zulip](https://leanprover.zulipchat.com/).

:::class "key-box"
This takes coordination among researchers, institutes, companies, and funders.
:::

:::notes
Mathematicians can contribute by deciding what belongs in the library and checking whether existing formalizations capture the intended mathematics. See the [ICARM Formal Commons workshop](https://icarm.io/events/2026/formal-commons/) for an example of how these conversations start.
:::

# Thank you

%%%
state := "title"
%%%

[Explore Tau Ceti](https://taucetiproject.org/) · [Contribute](https://taucetiproject.org/contribute.html)

See also Adam Topaz’s talk [Building the Formal Commons](https://formal-commons-talk.pages.dev/) and Jane Shi’s talk [Bridging the LMFDB and Lean](https://taucetiproject.org/blog/2026-12-06-jane-shis-slides-from-the-fields-institute/).

:::class "event"
This slide deck was built in Verso: [kim-em/Formalization-of-PDEs-at-SLMath-20261207](https://github.com/kim-em/Formalization-of-PDEs-at-SLMath-20261207)
:::

# References

%%%
state := "references"
%%%

:::::hstack
::::vstack
1. OpenAI: [GPT-f in Lean](https://github.com/jesse-michael-han/lean-gptf)
2. OpenAI: [Solving (some) formal math olympiad problems](https://openai.com/index/formal-math/)
3. Wu, Y., Jiang, A.Q., Li, W., Rabe, M.N., Staats, C., Jamnik, M., Szegedy, C.: [Autoformalization with large language models](https://arxiv.org/abs/2205.12615)
4. Morrison, K.: [Sagredo](https://www.youtube.com/watch?v=CEwRMT0GpKo)
5. Google DeepMind: [AI achieves silver-medal standard solving International Mathematical Olympiad problems](https://deepmind.google/blog/ai-solves-imo-problems-at-silver-medal-level/)
6. Morph Labs: [De Bruijn’s abc result](https://github.com/ghostofpokemon/lean-abc-true-almost-always)
7. Harmonic: [Aristotle’s IMO 2025 solutions](https://github.com/harmonic-ai/IMO2025)
8. Math Inc.: [Introducing Gauss](https://www.math.inc/gauss)
9. Math Inc.: [Sphere packing in dimension 8](https://github.com/math-inc/Sphere-Packing-Lean)
10. Buzzard, K.: [Human mathematicians are being outcounterexampled](https://xenaproject.wordpress.com/2026/07/20/human-mathematicians-are-being-outcounterexampled/)
11. [PutnamBench leaderboard](https://trishullab.github.io/PutnamBench/leaderboard)
12. Anthropic: [Formalizing Fermat’s Last Theorem](https://www.anthropic.com/research/formalizing-fermats-last-theorem)
13. Axiom: [Formalizing the Enormous Theorem](https://axiommath.ai/research/the-enormous-theorem-formalized/)
::::

::::vstack
14. Axiom: [The Stacks Project formalized](https://axiommath.ai/research/the-stacks-project-formalized/)
15. Alpöge, L.: [RH and Dirichlet GRH](https://alpo.ge/remark.pdf)
16. Anthropic: [VP ≠ VNP](https://github.com/anthropics/formal-math/tree/vp-vnp/vp-vnp)
17. OpenAI: [Matrix multiplication exponent ω = 9/4](https://github.com/openai/math/blob/main/lean/docs/107.md)
18. Google DeepMind: [Formal Papers](https://github.com/google-deepmind/formal-papers)
19. OpenAI: [¬SPC₄](https://github.com/openai/math/blob/main/lean/docs/381.md)
20. The mathlib Community: [The Lean mathematical library](https://mathlib.org/). CPP 2020
21. The Tau Ceti Project: [Tau Ceti](https://taucetiproject.org/)
22. Mathlib Initiative: [Formal Frontier](https://github.com/FormalFrontier)
23. Degenne, R., Morrison, K.: [lean-quality-indicators](https://github.com/RemyDegenne/lean-quality-indicators)
24. Avigad, J., Buzzard, K., Commelin, J., Degenne, R., Morrison, K., Nash, O., Topaz, A.: [How to formalize all of mathematics](https://xenaproject.wordpress.com/2026/10/16/how-to-formalize-all-of-mathematics/)
25. ICARM: [Formal Commons workshop](https://icarm.io/events/2026/formal-commons/)
26. Topaz, A.: [Building the Formal Commons](https://formal-commons-talk.pages.dev/). 29 October 2026
27. Shi, J.: [Bridging the LMFDB and Lean & auto-formalization via Tau Ceti](https://taucetiproject.org/blog/2026-12-06-jane-shis-slides-from-the-fields-institute/). Fields Institute, 16 November 2026
::::
:::::
