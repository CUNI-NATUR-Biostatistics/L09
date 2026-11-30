# L09 pre-teaching review (2026-11-23)

## Scope and decisions

- Trigger: Ondřej Mottl asked for a review of all L09 parts (learning materials, presentation, R exercise, Moodle questions) against the current instructions before teaching on 2026-11-30.
- Basis: rules changed after the L09 polish approval of 2026-10-19 and the glossary alignment of 2026-10-21: title-image format (2026-10-19), terminology review (2026-10-20), no glossary calls in headings (2026-10-21), a/b to L05 and β̂ from L06 (2026-10-28), standing practices (2026-11-02), bold for newly introduced terms (2026-11-06), link funkce and the L11/L12 swap (2026-11-16). L08 was revised on 2026-11-18 (released `L08-v1.6.0-20261119`), which changes what L09 may assume and reference.
- Reviews: independent read-only subagents with the canonical prompts: `vision-corrector.md` for the skripta and for the deck, `exercise-reviewer.md` for the exercise (with a clean `--vanilla` run and reference solutions of all 28 tasks), each with Sonnet at medium effort because they are complete-artifact reviews; `glossary-coverage-reviewer.md` with Haiku at low effort because it is a bounded check. The coordinator checked the main findings against source and the rendered PDFs (skripta 34 pages, rendered 2026-10-21; deck 55 slides, rendered 2026-10-26).
- Moodle: no L09 bank exists in `_internal/moodle/questions/`; only the knowledge file `moodle/knowledge/L09.yaml`, which passes `check_knowledge_file.R L09`.
- Decisions by Ondřej Mottl (2026-11-23):
  - D1: standing practices as recommended: add the residual histogram and an independence statement to all three parts; for SE/CI and the confidence band, tell students once that this lesson compares models rather than interpreting coefficients.
  - D2: fix all findings, including the low ones.
  - D3: exercise timing stays as it is (no change to U03 or U08 for time).
  - D4: a subagent writes the first draft of the L09 Moodle bank (`_internal`, uncommitted on `main`).
  - D5: branch `fix/l09-pre-teaching-review` created from `main` (`2af8ca0`) to start the edits. Ondřej reviews all changed parts himself before anything is published; no push, PR, PollsLive activation or release yet.

## Starting knowledge and prior-practice check

Derived from `_internal/moodle/knowledge/L00`–`L08.yaml`: a/b through L05; $\hat\beta_j$ in R row order from L06; `lm()` with numeric and categorical predictors, `summary()`, `coef()`, `confint()`, `predict()` with `interval = "confidence"`, `anova()`, `emmeans()`; residual plot, residual histogram, Q–Q plot and Cook's distance with 4/n (Cook in the main flow since the L04 deck); SE and 95% CI (L04); reference group (L06); conditional interpretation and correlated predictors (L07); interaction, „model bez interakce (aditivní)“ and „model s interakcí“ (L08). L08 uses 31 black-cherry trees with height as a predictor of volume; L09 uses different trees with height as the response.

`Rscript R/check_prior_practices.R L09` (2026-11-23, before changes): 41 applied, 18 missing, 10 not triggered. Dispositions after reading:

| Practice | Skripta | Deck | Exercise |
|---|---|---|---|
| `plot_residual_histogram` (L03) | missing → add (D1) | missing → add (D1) | missing → add (D1) |
| `check_independence_from_design` (L03) | missing → add (D1) | missing → add (D1) | regex hit is „nezávislé hlasy“ (false positive) → add (D1) |
| `report_standard_error`, `report_confidence_interval` (L04) | missing for the chosen model → omitted with reason stated to students (D1) | slide 12 prints Std. Error; no CI → same | missing → same |
| `show_confidence_band` (L04) | missing → omitted with reason stated to students (D1) | missing → same | not triggered |
| `plot_distribution_before_summary` (L01) | omitted with reason: the scatter plot of both variables comes before any summary or model, and the species ranges are shown | same | same, recorded in the exercise blueprint |
| `check_predictor_correlation` (L07) | not applicable (one numeric and one categorical predictor); the overlap of the species' diameter ranges is named as the corresponding check | not applicable | — |
| `interpret_coefficient_conditionally` (L07) | applied | applied (slide 16 „při stejném průměru“; regex miss) | — |

`Rscript R/check_terminology.R L09`: 7 candidates. False positives: skripta 401 („nevysvětlené“), 698 and 1656 (slug `rezidualni-smerodatna-odchylka`), exercise 156 and 1338 („vzorcích“ = formulas), exercise 402. Real: skripta 1521 box title „Předpověď před výsledkem“ (non-preferred „předpověď“).

## Release and PollsLive state at review time

- Latest release `L09-v1.3.0-20261019` is at `7fb6b18`; `main` has two more commits (terminology alignment, DeckTape switch). Students currently get the older materials.
- Uncommitted on `main` at review time and carried to the fix branch: the `_brand` sync of `theme/presentation_components.scss` (smaller quiz-question headings) and `theme/brand_manifest.json`, plus re-rendered `Presentation/presentation.html`, `presentation.pdf` and `docs/index.html`. The next render also pulls `_brand` `b47eb7b` (2026-11-16, callout titles kept with their body).
- PollsLive: the activation in `_pollslive/pollslive/activation-2026-27.json` (approved 2026-10-13, input checksum `a2b8402b…`) does not match the current quiz (`83dcbb99…`, synchronized 2026-10-26 from `2af8ca0`); the quiz was edited on 2026-10-15, 2026-10-19 and 2026-10-21. `node pollslive/cli.mjs validate … --manifest` fails, so the poll would refuse to open. A new activation PR is needed; no `quiz.json` edit is needed: the deck reviewer confirmed the questions, keys and evidence are still true for the revised L08 (L08 data identical, Q2 group means recomputed; Q1 and Q3 coefficients not recomputed).

## Findings

### Skripta (`Learning_materials/skripta.qmd`)

No HIGH finding. Equation progression, inline numbers, backward references to L08 and the forward reference to L10 hold.

- S1 [rule change] bold at first introduction: 1139 bold sits on the English gloss, not on „koeficient determinace R²“; „kandidátní model“ (503), „vnořené“ modely (1245) and „vyhlazená křivka“ (1721) not bold; RSS (698) re-bolded although known from L04.
- S2 [rule change] residual histogram missing for the chosen model (1721–1848).
- S3 [rule change] SE/CI of the chosen model and confidence bands around the candidate lines are absent without a stated reason.
- S4 [rule change] independence of the trees never mentioned.
- S5 [rule change] terminology: „predikce průměrem“ (710 heading), „průměrový model“ (712): use „model s jediným průměrem“; box title „Předpověď před výsledkem“ (1521).
- S6 [older] Cook's distance (1848) is defined from scratch; students know it since L04 and used it in L08: short callback instead.
- S7 [older] hidden chunk `pripravit-priklad-r2` (716–828, about 110 lines) creates values first used 120–380 lines later.
- S8 [older] layout: pages 15 and 16 half blank (forced page break at 708; heading 14 separated from its figure), a third blank on pages 18 and 28; residual table headers hyphenate (p. 19); long text-relationship displays reach the margins (pp. 20, 23); one orphaned TOC line on p. 2.
- S9 [older] `mod_spolecny` fitted twice in visible code (371, 517).
- S10 [older] colleague's „AIC 395“ (1644) equals the additive model's AIC.
- S11 glossary: missed first occurrences: pozorováními (169), vnořené (1245, 1926), adjustované R² (1712), kandidátů (1909), Kandidáty (1923). The five slugs missing in October now exist and are wrapped; no calls in headings, no unknown slugs, no duplicates. The reported „Odezvou je výška stromu“ (362) is correct Czech and stays.

### Deck (`Presentation/presentation.qmd`; slide numbers of the 55-slide render)

No HIGH finding. Opening order, six H1 dividers, the 3:4 title image and the four illustrations with AI disclosure and records hold.

- P1 [rule change] speaker note on 50 says Cook's distance was „v předchozích lekcích jen v doplňujícím textu“; false (main flow since the L04 deck, also L08).
- P2 [rule change] residual histogram missing on 49.
- P3 [rule change] „nelinearita“ never named (49, 52); only the picture word „oblouk“.
- P4 [rule change] bold at first introduction: „kandidátní model“ (16), „celkový součet čtverců“ (24).
- P5 [rule change] independence never mentioned; SE/CI and bands absent without a stated reason (11, 19).
- P6 [rule change] terminology: „predikce průměrem“ (23), „Predikce bez prediktoru“ (29 and notes), „odhadovaná výška“ (11).
- P7 [rule change] the L08 names „model bez interakce (aditivní)“ and „model s interakcí“ are not linked to „Posun mezi druhy“ and „Různé sklony“.
- P8 [older] composition: 31 and 44 option cards and answer tightly stacked; 44 stack floats in the middle with empty space above; 49 two small plots with text crowded at the bottom.
- P9 [older] 36 card title uppercases „k = 4“ to „K = 4“.
- P10 [older] orange marks residuals, caveats and general emphasis („předem“, „nejmenší RSS“).
- P11 [older] 28 GIF shows frame 1 (R² = 0) in the PDF.
- P12 [older] `GENERATED_IMAGES.md`: historical G2–G4 headings give old slide numbers (45, 40, 53 instead of 47, 42, 55).
- P13 [older, upstream] 4–6 stray „: −1,76 mm“ after „SPRÁVNÁ ODPOVĚĎ“ in the offline PollsLive variant: generated text in `_pollslive`/`_brand`, not a lesson-source fix (already reported as L08 C12 and L09 C11).

### Exercise (`Exercises/cviceni.R`)

No HIGH finding. Clean `--vanilla` run from the student layout; all 28 tasks solved in an untracked harness; every expected value reproduced.

- E1 [rule change] U07 has no residual histogram.
- E2 [rule change] no SE/CI for the chosen model and no stated reason.
- E3 [older] core route 90–105 min for an absent beginner against 85–95 (blueprint 70). Kept as is (D3).
- E4 [older] code inside `Zadání` in N02, N04, N09, N10, N13, N15.
- E5 [rule change] „odhad“ for predictions on a new grid (U03, N02, N04, N16 prose).
- E6 [rule change] „referenční úroveň“ (refresher, about line 120) instead of „referenční skupina“.
- E7 [older] `identical()` first used in the N09 hint without explanation.
- E8 [older] N16 asks for `range()` per species without a pointer to a selector.
- E9 [rule change] independence and „nelinearita“ not named.

## Story-map amendments

Status: proposed 2026-11-23 before drafting. Approved by Ondřej Mottl on 2026-11-23: „I approve the ammendment“, confirmed separately for the presentation amendment and the learning-materials amendment when asked; no revisions requested.

### Presentation amendment

The deck keeps 55 slides; no slide is added or removed.

| Slide | Change | Source |
|---|---|---|
| 11 „Jedna společná přímka pro všechny druhy“ | „odhadovaná“ → „odhadnutá“ výška. | P6 |
| 16 „Tři modely vyjadřují tři biologické představy“ | Bold **kandidátní modely** at first use; small key under the glyphs: „Posun mezi druhy = model bez interakce (aditivní) · Různé sklony = model s interakcí (z minulé lekce)“. | P4, P7 |
| 17 „Všechny tři modely odhadneme ze stejných 63 stromů“ | One footer line: „Přímky kreslíme bez pásů spolehlivosti a koeficienty nevykládáme s intervaly: dnes modely porovnáváme, ne vykládáme jejich koeficienty.“ | P5, D1 |
| 23 „Je přímka lepší než predikce průměrem?“ | Heading „Je přímka lepší než jediný průměr?“; visible copy and notes „model s jediným průměrem“. | P6 |
| 24 „Jak velké jsou rozdíly výšek kolem průměru?“ | Bold **celkový součet čtverců** at first use. | P4 |
| 29 „Stejných šest stromů, čtyři natočení přímky“ | „Predikce bez prediktoru“ → „model s jediným průměrem“ (copy and notes). | P6 |
| 28 (GIF) | PDF/static state shows the fitted line with its R² instead of frame 1 (poster frame), so the prompt makes sense offline. | P11 |
| 31, 44 (votes) | Vertical gap between option cards and the reveal; stack centred with the heading (as on 34 and 38). | P8 |
| 36 „Jak R² opravit za počet koeficientů?“ | Keep „k“ lowercase and italic (outside the uppercased card title). | P9 |
| 41 and others with orange emphasis | General emphasis („předem“, „nejmenší RSS“) moves from orange to the indigo highlight; orange stays for residuals and caveats. | P10 |
| 49 „Zůstává v residuích modelu Posun mezi druhy nějaký vzorec?“ | Three panels: residuals vs fitted (with the smoothing curve), residual histogram (callback „stejně jako v minulé lekci“), Q–Q graf; larger panels; reading line names the pattern „oblouk (nelinearita)“; pair prompt becomes a fragment so the bottom is not crowded. | P2, P3, P8 |
| 50 „Které stromy ovlivňují model nejvíc?“ | Visible line becomes a callback („Cookovu vzdálenost známe z minulých lekcí: …“); speaker note corrected. | P1 |
| 52 „Který model lze pro tyto stromy nejlépe obhájit?“ | Limitations: „residua tvoří oblouk (nelinearita)“; new item „každý strom je v datech jednou a bereme stromy jako nezávislé; jak byly vybrány, dokumentace dat neuvádí“. | P3, P5 |
| `GENERATED_IMAGES.md` | Historical G2–G4 headings get the current slide numbers 47, 42, 55. | P12 |

Not in the lesson branch: P13 (upstream generator in `_pollslive`/`_brand`; needs its own authorization).

### Learning-materials amendment

| Section | Change | Source |
|---|---|---|
| „Jeden řádek tabulky představuje jeden strom“ | After the range sentence: the overlap of the species' diameter ranges named as the check that diameter and species are not interchangeable (callback to correlated predictors); one sentence on independence: each tree is one row, the documentation does not say how the trees were selected, so we treat them as independent observations, which follows from data collection, not from a graph. | S4, practice dispositions |
| „Jak vztah popíšeme jedním lineárním modelem?“ / „Tři modely vyjadřují…“ | `mod_spolecny` fitted once and reused (comment at the second use); bold **kandidátní model** at line 503. | S9, S1 |
| „Který model prochází nejblíže pozorovaným stromům?“ | One sentence after the three-panel figure: lines without confidence bands and no coefficient intervals, because this lesson compares models rather than interpreting coefficients (both known from earlier lessons). | S3, D1 |
| „Co už víme o residuích…“ to „Jak velké jsou rozdíly výšek…“ | RSS unbolded at 698; forced page break at 708 removed; heading „Je přímka lepší než jediný průměr?“; „průměrový model“ → „model s jediným průměrem“; six-tree figures smaller so headings stay with their figures; hidden chunk `pripravit-priklad-r2` split into chunks placed before first use. | S1, S5, S7, S8 |
| Residual table and the text-relationship displays (pp. 19, 20, 23) | Shorter column headers; shorter labels in the long text-only equations. | S8 |
| „Jakou část variability zachytil model?“ | Bold around the wrapper „koeficient determinace R²“; English gloss in italics. | S1 |
| „Proč R² po přidání členu neklesne?“ | **vnořené** modely bold and glossary-wrapped. | S1, S11 |
| „Kdy může adjustované R² klesnout?“ | Box title „Co čekáte?“ instead of „Předpověď před výsledkem“. | S5 |
| „Co nám říkají rozdíly AIC…“ | Colleague's AIC becomes a value unrelated to the three models („kolem 500“). | S10 |
| „Stačí dobré skóre k tomu, aby byl model dobrý?“ | **vyhlazená křivka** bold at first use; the arch named as „oblouk, tedy nelinearita“; new residual histogram of `mod_aditivni` before the Q–Q graf with callback „stejně jako v minulé lekci“ and a computed description; Cook's distance as a short callback instead of a new definition. | S1, S2, S3, S6 |
| „Který model lze… obhájit?“ | Limitations name the independence assumption. | S4 |
| Glossary misses | Wrap pozorováními (169), adjustované R² (1712), kandidátů (1909), Kandidáty (1923), vnořeného (1926). | S11 |
| Layout | Re-render with the current `_brand`; check pages formerly 15–18, 28 and the TOC page. | S8 |

### Exercise changes (no story-map gate; blueprint addendum follows)

E1 histogram line in the U07 scaffold, `Zadání` clause and expected result; E2 one-line student note in U08 that coefficient intervals and bands are not used because the models are compared; E4 code moved from `Zadání` into short example blocks before the task headings; E5 „predikce“ in prose (object names kept); E6 „referenční skupina“; E7 `identical()` explained in the hint; E8 pointer to the selector from U03; E9 independence and „nelinearita“ named in U07/U08. Afterwards: clean-session run, harness re-solve, independent re-review.

## Changes

### Learning-materials changes (`Learning_materials/skripta.qmd`)

Every row of the approved learning-materials amendment implemented. Rendered with `R/render_skripta.R` (R 4.5.1, `QUARTO_R` set): HTML and a 35-page PDF (was 34); changed pages inspected as images.

- Data section: species-range overlap named as the check from the lesson on correlated predictors; independence paragraph (one row per tree, selection not documented, judged from data collection); „predikovat“ in the L08 bridge; „pozorováními“ wrapped in the outcomes.
- Candidate section: **kandidátní model** bold; `mod_spolecny` fitted once (comment at the second chunk); one paragraph after the three-panel figure on why bands, SE and CI are not shown (glossary: pás spolehlivosti, standardní chyba, interval spolehlivosti).
- Six-tree R² example: RSS unbolded; forced page break at the old line 708 removed and one added before „Jak velké jsou rozdíly výšek…“ so the heading stays with its figure; heading „Je přímka lepší než jediný průměr?“, „model s jediným průměrem, známý jako nulový model“; the 110-line hidden chunk split into four chunks placed before first use; six-tree figures 3,6 and 3,8 in; residual table with short headers and units in the caption; the substituted R² display split over two aligned lines; the adjusted-R² text equation shortened („nezachycený podíl variability × úprava za počet koeficientů“, introduced in the sentence before).
- Bold at first introduction: **koeficient determinace R²** (wrapper bold, English gloss italic), **vnořené** modely (also glossary-wrapped), **vyhlazená křivka**.
- Diagnostics: new visible `hist()` of the residuals of `mod_aditivni` („stejně jako v minulé lekci“) with a computed description (range −11,1 to +7,8 m; humps near −5 and +3 m) guarded by `stopifnot()` (two separated humps on either side of zero, longer negative tail); the arch named as nelinearita; Cook's distance as a callback („Stejně jako v minulých lekcích…“); the decision box and its answer include the histogram; the limitations name the independence assumption.
- Other: box title „Co čekáte?“; the colleague's AIC 512; glossary wraps at the first occurrence in „Ukazují R²…“, „Jak porovnávat…“ and „Shrnutí“, later duplicates in those sections unwrapped.
- Layout after the render: pages 15–17 full, heading 14 with its figure, residual table without hyphenated headers, equations inside the margins. Remaining: the residual-plot code fills page 28 and its figure moves to page 29, leaving the lower third of page 28 empty (code and figure together are taller than the space); the TOC still ends with one line on page 2.

Independent re-review (same `vision-corrector.md` subagent, Sonnet at medium effort): all findings resolved; three items raised. Fixed: histogram alt text no longer hard-codes values. Rejected with reason: „nulový model“ as a new term (it is taught in L04, `skripta.qmd:1512`, with a glossary call, so „známý jako“ is a true callback and no bold is needed); blank thirds on pages 18 and 29 (the figures are too tall for the remaining space; shrinking them below about 2,5 in would hurt legibility). Glossary re-check (`glossary-coverage-reviewer.md`, Haiku at low effort): no call in a heading, no unknown slug, no duplicate within a section; three missed first occurrences (pozorování, koeficientů, nejistota) wrapped by the coordinator.

### Presentation changes (`Presentation/presentation.qmd`, `Presentation/Materials/GENERATED_IMAGES.md`)

Every row of the approved presentation amendment implemented; the deck keeps 55 slides. Offline renders with `R/render_presentation.R` (R 4.5.1 first on `PATH`, `POLLSLIVE_RENDER_MODE=offline`, `BIOSTAT_POLLSLIVE_CLIENT_SOURCE` set to the client cache after checking with a per-command `safe.directory` that it is at the pinned `17a62da` and clean); all changed slides inspected as images.

- 11 „odhadnutá“; 16 L08 name key and **kandidátních modelů**; 23 heading „Je přímka lepší než jediný průměr?“ and „Model s jediným průměrem“; 24 **celkový součet čtverců**; 28 GIF starts at the fitted line (the PDF shows R² 0,824); 29 copy and notes „jediný průměr“; 31 and 44 centred stacks with gaps; 49 three panels (residuals with the smoothing curve, histogram with the bins of `hist()`, Q–Q), integer count axis, guard on the two humps, reading line „oblouk (nelinearita) · histogram má dva vrcholy · Q–Q graf není přímý“, prompt „Histogram a Q–Q graf znáte z minulých lekcí“, notes updated; 50 Cook's distance as a callback, notes corrected, plot slightly lower; 52 limitations „oblouk (nelinearita)“ and „stromy bereme jako nezávislé (výběr stromů není popsán)“; general emphasis moved from orange to indigo (předem, obhájit volbu modelu, druhy důkazů, úprava zvítězila, obecně vyplatí, dostatečně zlepší shodu); `GENERATED_IMAGES.md` G2–G4 headings now 47, 42, 55.
- Deviations from the amendment, recorded: the bands/intervals sentence sits on slide 19 under „Je proto nejlepší?“ instead of 17 (no room under the code); coefficient cards on 36 say „4 koeficienty“ etc. instead of „k = 4“ (the card title is uppercased and k is introduced on 37); RSS keeps orange because it is a residual quantity.
- Independent re-review (same `vision-corrector.md` subagent, Sonnet at medium effort): all findings resolved, ready for human review; four low items, three fixed (slide 49 prompt was not true of L08, whose three graphs were histogram, Q–Q and Cook; slide 19 sentence one size larger; slide 50 strip clearance); one rejected (bold for „nelinearita“, which is not new in L09).

### Prior-practice check after the changes

`Rscript R/check_prior_practices.R L09` (2026-11-23, after the changes): 53 applied, 6 missing, 10 not triggered. Remaining rows: `check_predictor_correlation` skripta (applied: callback to correlated predictors in the data section; the regex misses „korelovaných prediktorech“) and deck (not applicable: one numeric and one categorical predictor); `interpret_coefficient_conditionally` deck (applied on 16, regex miss); `report_confidence_interval` deck, `report_standard_error` deck and exercise (omitted with the reason stated to students on slide 19 and in U08; slide 12 prints the Std. Error column).

### Exercise changes (`Exercises/cviceni.R`)

See the addendum „Pre-teaching review 2026-11-23“ in `2026-10-19-exercise-polish-blueprint.md`: histogram in U07, SE/CI note in U08, independence and nelinearita, predikce and referenční skupina, supplied code moved before the task headings, `identical()` and the N16 selector explained. Clean-session run, harness re-solve and independent re-check passed.

### Moodle (`_internal`, uncommitted on `main`)

- First draft of the L09 `sebetest` bank (D4) by a subagent (Sonnet at high effort, because drafting a whole bank is long multi-file authoring with R builders): `moodle/ideas/L09_brainstorm.md` (35 ideas), `moodle/questions/L09/` (`L09.yaml`, `L09.selection.yaml`, `artifacts.R`, `generated/`), new builder `moodle/R/candidate_scenarios.R`; no shared builder changed. 82 questions in 17 families, U1 20 / U2 34 / U3 28, all nine formats; build without warnings, `test_pattern_checks.R` passes (23/23). Not yet done: ablation gate, independent key review (`question-reviewer.md`), owner approval. Open points named by the drafter: no `data-realna` tag (needs a small shared builder change), two families with invented round numbers (`r2-z-ss`, `adj-r2-vypocet`), hand arithmetic in `adj-r2-vypocet`, only two arch contexts for `diagnostika-oblouk`, U2 heavier than U1.
- `moodle/knowledge/L09.yaml`: two source references updated to the renamed heading „Je přímka lepší než jediný průměr?“ and box „Co čekáte?“; `check_knowledge_file.R L09` passes. The `built_from` stamp still names `2af8ca0` and needs a restamp after the new release.

## Human review of the skripta, round 1 (2026-11-26)

Comments by Ondřej Mottl after reading the skripta (render of 2026-11-23):

1. Questions and answers are formatted differently from the previous lessons.
2. „Sestavte pracovní postup“ is self-explaining; the same is said just above.
3. The narrative of model selection should be expanded to predictor selection: comparing models with and without a specific predictor.
4. „Jeden řádek tabulky…“: say that height and diameter are connected and that we want to predict how tall a tree is from the diameter alone, which is easier to measure.
5. „Jak vztah popíšeme jedním lineárním modelem“: the figure has no confidence band; add it or say why.
6. „Co už umíme přečíst ze summary()“: more repetition of what students know (skippable).
7. „Model 1 … odhadli už výše“: show the fit again, with a comment that it is the same model.
8. „Je přímka lepší než jediný průměr?“: describe the null model better (known from earlier lessons; it assumes a zero slope, the same as a straight horizontal line at the mean); the total sum of squares is also the largest RSS a fitted line can have.
9. „Jakou část variability zachytil model?“: explain what R² = 1 and R² = 0 mean.
10. „Dostaneme stejné R² také ze summary()“: show the output and point to where the number is.
11. „Jak vyvážit shodu a jednoduchost modelu?“: say that this is a different approach from R²: visual evaluation, R², then criteria such as AIC.
12. „Ukazují R², adjustované R² a AIC…“: the table lacks ΔAIC.
13. The ending lacks a section on predictor selection; possibly include the null model in all comparisons.

Facts checked by the coordinator: in L06–L08, 25 of 26 question boxes are followed by a collapsed `box-result` „Možná odpověď“; in L09 only 2 of 19 are, the rest are answered in a plain paragraph right after the question. „Nulový model“ is taught in L04 (`skripta.qmd:1512`, glossary call). For the 63 trees: `vyska_stromu_m ~ 1` R² 0, adjusted R² 0, AIC 488,62; `~ druh_stromu` R² 0,051, adjusted R² 0,020, AIC 489,31 (higher than the null model); `~ prumer_kmene_cm` AIC 398,64; `+ druh_stromu` 395,44; `* druh_stromu` 398,27.

Decision by Ondřej Mottl (2026-11-26) on comment 13: five candidates in every comparison: null model, diameter, species, diameter + species, diameter × species. Deck, exercise and the Moodle draft follow after the skripta, each with its own amendment.

### Learning-materials amendment, round 1

Status: proposed 2026-11-26 before drafting; approved by Ondřej Mottl on 2026-11-26 („I approve the skripta amendment“), no revisions requested.

Candidate names used throughout (numbering follows the decision): 1 „Jediný průměr“ (`vyska_stromu_m ~ 1`, nulový model), 2 „Společná přímka“ (`~ prumer_kmene_cm`), 3 „Průměry druhů“ (`~ druh_stromu`), 4 „Posun mezi druhy“ (`~ prumer_kmene_cm + druh_stromu`), 5 „Různé sklony“ (`~ prumer_kmene_cm * druh_stromu`). Nesting: 1 ⊂ 2 ⊂ 4 ⊂ 5 and 1 ⊂ 3 ⊂ 4.

| Section | Change | Comment |
|---|---|---|
| All question boxes | Every answer paragraph that follows a `box-question` moves into a collapsed `box-result` „Možná odpověď“, as in L06–L08 (about 15 boxes). Where the answer is computed text after a hidden chunk, the chunk stays before the box. „Přiřaďte koeficienty k modelům“ keeps the coefficient list as its reveal. | 1 |
| „Co už s daty umíme udělat?“ | The box „Sestavte pracovní postup“ and the repeated paragraph are replaced by an L08-style retrieval box „Vybavte si minulou lekci“ (what `y ~ x + skupina` and `y ~ x * skupina` assume) with a collapsed answer; one sentence keeps the familiar workflow. | 2 |
| „Jeden řádek tabulky…“ | Opening motivation: height and diameter of a tree are connected; diameter is measured easily with a tape, height is hard to measure in a dense stand; we want to predict height from diameter and ask which predictors the prediction needs (diameter, species, both, different slopes). | 3, 4 |
| „Jak vztah popíšeme jedním lineárním modelem?“ | 95% confidence band added to the common line (visible `predict(..., interval = "confidence")` on a diameter grid and two dashed `lines()`), with one sentence callback to the earlier lesson. | 5 |
| „Co už umíme přečíst ze `summary()`?“ | New collapsed box „Připomenutí: části výstupu `summary()`“: Call, Residuals, Coefficients (Estimate, Std. Error, t value, Pr(>\|t\|)), Residual standard error with degrees of freedom, F-statistic, each with its value from the output computed inline and a one-line reading; the two R² lines stay as the open question. | 6 |
| „Je jeden model…“ / „Tři modely vyjadřují…“ | Heading becomes „Pět modelů vyjadřuje pět představ“; the candidate table gets five rows with formula and biological idea, and a sentence that neighbouring models differ by one predictor or term, so comparing them asks whether the model needs that predictor. Candidate chunk: `mod_nulovy`, `mod_spolecny` refitted with the comment „stejný model jako výše; pro přehled ho odhadneme znovu“, `mod_druh`, `mod_aditivni`, `mod_interakce`. | 3, 7, 13 |
| „Který model prochází nejblíže pozorovaným stromům?“ | Five panels (3 + 2) in the decided order; „Jediný průměr“ and „Průměry druhů“ draw horizontal lines; the question and answer adapt. | 13 |
| „Je přímka lepší než jediný průměr?“ | Null model described as a model: `lm(vyska_stromu_m ~ 1)` shown on the six trees, its only coefficient equals the mean (computed), it is a line with slope 0, „nulový model“ as a callback; the total sum of squares is the RSS of the null model, and the least-squares line cannot have a larger RSS, because slope 0 is one of the lines it can choose. | 8 |
| „Jakou část variability zachytil model?“ | Paragraph on the two limits: R² = 0 when the model is no closer to the points than the null model (RSS = SS_total); R² = 1 when every point lies on the line (RSS = 0); values between, tied to the six-tree 0,824. | 9 |
| „Dostaneme stejné R² také ze `summary()`?“ | Visible `summary(object = mod_spolecny)` again with a sentence pointing to the line `Multiple R-squared` near the end of the output and its value (computed). | 10 |
| „Proč R² po přidání členu neklesne?“ | Five-row R² table; text: along each nested chain R² does not fall (0 → 0,768 → 0,793 → 0,797 and 0 → 0,051 → 0,793); „Průměry druhů“ has more coefficients than „Společná přímka“ but a much lower R², so R² comparisons by number of coefficients work only for nested models. | 13 |
| „Které koeficienty jednotlivé modely odhadují?“ | Five models in the list (1, 2, 3, 4, 6 coefficients); question and sentence adapt. | 13 |
| „Stačí zlepšení R²…“ / „Kdy může adjustované R² klesnout?“ | Tables with five rows; one sentence on „Průměry druhů“: adjusted R² close to 0. Worked example stays on „Posun mezi druhy“. | 13 |
| „Jak vyvážit shodu a jednoduchost modelu?“ | Opening overview of three ways to judge candidates: by eye (lines and residuals), by fit alone (R²), and by criteria that weigh fit against complexity (adjusted R², and AIC as a different approach built on likelihood rather than on a share of variability). | 11 |
| „Co nám říkají rozdíly AIC…“ | Five-row AIC/ΔAIC table; the worked ΔAIC example stays on „Společná přímka“ (index changes in code only). | 13 |
| „Ukazují R², adjustované R² a AIC na stejný model?“ | ΔAIC column added; five rows; question and answer adapt. | 12, 13 |
| New section after the comparison table: „Které prediktory model potřebuje?“ | Pairs that differ by one predictor or term, with ΔAIC and adjusted R² from the table: průměr (1 → 2 and 3 → 4), druh (1 → 3 and 2 → 4), interakce (4 → 5). Reading: diameter clearly needed; species alone does not help (AIC higher than the null model), but helps once diameter is in the model, because species differ at the same diameter (callback to conditional interpretation of predictors); the interaction is not worth its two coefficients. Question box with a collapsed answer. | 3, 13 |
| Diagnostics, conclusion, „Jak porovnávat…“, „Co bude následovat dál“, „Shrnutí“, „Závěrečná otázka“ | „tři kandidáti“ → five candidates where the set is meant; the arch statements stay with the three diameter models (the two models without diameter draw horizontal lines); the workflow list names comparing models with and without a predictor; Shrnutí gets one bullet on predictor selection. | 13 |
| Výsledky učení | Fourth outcome names comparing models with and without a given predictor. | 3 |
| Glossary and terminology | Wrappers for new prose (nulový model, vnořené modely in the new places, prediktor); no calls in headings; „predikce“ for heights of new trees, „odhadnutá hodnota“ for fitted values. | — |

Not in this amendment: deck, exercise, Moodle draft and `moodle/knowledge/L09.yaml` (they follow the skripta once it is approved, each with its own amendment); PollsLive quiz (asks about L08, unaffected).

### Round-1 changes (`Learning_materials/skripta.qmd`, 2026-11-26)

Every row of the round-1 amendment implemented. Rendered with `R/render_skripta.R` (R 4.5.1): HTML and a 43-page PDF (was 35); new and changed pages inspected as images.

- 15 answers moved into collapsed „Možná odpověď“ boxes (the computed residual answer keeps its hidden chunk before the box); the coefficient list stays the reveal of its question.
- Opening: retrieval box „Vybavte si minulou lekci“ (`+` vs `*`) with a collapsed answer; the workflow kept in one paragraph.
- Data section: motivation for predicting height from diameter (tape vs. seeing the top in a dense stand) and the three predictor questions.
- Common line: fit and band computed in one visible chunk (`predict(..., interval = "confidence")` on a 100-point diameter grid), plot with two dashed `lines()` in the next; text: band known from earlier lessons, narrow, yet 50 of 63 trees outside, because it describes the mean height (count computed, guarded).
- `summary()`: collapsed box „Připomenutí: známé části výstupu summary()“ with Call, Residuals, Coefficients, Residual standard error with degrees of freedom and F-statistic (test against the null model, as taught in L07); values inline.
- Candidates: heading „Pět modelů vyjadřuje pět biologických představ“, five-row table, explanation of `~ 1`, the pairs that differ by one predictor or term; visible chunk fits `mod_nulovy`, `mod_spolecny` (comment: same model as above, refitted for overview), `mod_druh`, `mod_aditivni`, `mod_interakce`.
- Five-panel figure (3 + 2) with horizontal lines for the models without diameter; question asks also where the distances are longest; band/interval sentence adapted („Ve srovnání pěti modelů už pásy spolehlivosti nekreslíme…“).
- Null model: described as a linear model with only the intercept, a horizontal line with slope 0 at the mean; visible `lm(vyska_stromu_m ~ 1)` on the six trees with `coef()` and `mean()` (row numbers guarded against the table); after the total sum of squares: it is the RSS of the null model and the largest RSS a least-squares line can have (guarded with `deviance()`).
- R²: the two limits R² = 0 and R² = 1 explained and tied to the six-tree value; `summary(object = mod_spolecny)` shown again with the pointer to `Multiple R-squared:` in the second-to-last line, then `$r.squared`.
- Nesting: five-row R² table; the two nested chains with their R² values; the species model has more coefficients but a lower R² than the common line (guarded); the warning box and the answer say „vnořené“.
- Coefficients: five models in the list; Czech plural for one coefficient fixed („1 koeficient“); question and sentence cover all five.
- Adjusted R²: coefficient counts listed as „1, 2, 3, 4 a 6“; one paragraph on the species model (adjusted R² 0,020).
- „Jak vyvážit shodu a jednoduchost modelu?“: overview of judging by eye, by R², and by criteria that weigh fit against complexity (adjusted R², AIC as a different approach based on how probable the data would be under the model), with a four-row table.
- AIC: five-row table; worked ΔAIC example on „Společná přímka“ by name; ΔAIC column in the final comparison table.
- New section „Které prediktory model potřebuje?“ with **výběr prediktorů** bolded: table of the five one-predictor pairs (change of adjusted R², change of AIC; guarded signs), three readings (diameter: AIC −90 to −94; species: +0,69 alone, −3,20 with diameter; interaction: +2,83), the reason (residual SD 11,3 m without diameter vs 5,5 m with it; species 3,6 to 4,2 m lower than *P. monticola* at the same diameter), callback to reading effects at the same value of the other predictor, question „Kterou informaci potřebuje lesník?“ with a collapsed answer.
- Conclusion, workflow list, „Co bude následovat dál“, Shrnutí (new bullet on predictor selection), Závěrečná otázka and its answer updated for five candidates; the arch statements now speak of the three candidates with diameter; learning outcome 4 names models with and without a predictor.
- Glossary audit (script): no unknown slug, no call in a heading, no duplicate within a `##` section.
- Layout: blank lower parts remain on page 10 (band code; code and figure are taller than a page) and page 17 (the five-panel figure needs a full page).

Independent re-review of the complete skripta (same `vision-corrector.md` subagent, Sonnet at medium effort): all 13 comments implemented, statistics and backward references correct, no high finding. Fixed by the coordinator: „predikovat“ used for fitted values in the candidate table, the adjusted-R² paragraph and the conclusion (now „nesouvisí“, „popisuje“, „nepopisují“; the forestry scenario keeps „predikovat“); guards added for the band, the species model's adjusted R² near zero, and the rankings stated about the final table (highest R², highest adjusted R², lowest AIC, models without diameter behind on all three measures); ASCII in R code (`→` in the table labels, ASCII minus in two comments); the forced page break before „Jak porovnávat modely…“ removed. The new band guard showed that „Pás je úzký“ overstated the band (2,8 m in the middle, 6,2 m at the ends); the text now gives both widths, computed. Not changed: the two blank areas above, the TOC spilling onto page 2, and a „Možná odpověď“ box split across two pages. Open for the owner: „výběr prediktorů“ is bolded as a new term but is not yet in `terminology.md` or `slovnik`. Final render: HTML and 43-page PDF.

Owner follow-up (Ondřej Mottl, 2026-11-26) on „Které prediktory model potřebuje?“: make it a discussion of model selection seen as predictor selection, without a new table; the comparison table in „Ukazují R², adjustované R² a AIC na stejný model?“ is enough for the decision. Implemented: the pairs table and its chunk removed; the section now explains that every candidate is a different combination of predictors, so choosing among candidates is also predictor selection (**výběr prediktorů**); three bullets read the pairs from the existing table with inline AIC differences (diameter −90,0 and −93,9; species alone +0,69, with diameter −3,20; interaction +2,83 and lower adjusted R²), all signs guarded; the paragraph on why species alone does not help stays; a closing paragraph says that predictor selection is the same comparison seen from another side, follows the same rules (candidates set in advance, same response and observations, no single number decides) and judges predictors inside whole models, because a predictor's value depends on the others. The forester question stays. Render: HTML and 43-page PDF, page 35 inspected.

Owner follow-up (Ondřej Mottl, 2026-11-26): add an extra box on forward selection of predictors, a very common method that he does not like, supported by literature; then add „výběr prediktorů“ to `terminology.md` and `slovnik`. Implemented:

- Collapsed box „Doplňující: Dopředný výběr prediktorů“ at the end of „Které prediktory model potřebuje?“, before the forester question: what forward selection is (start at the null model, add the term that improves AIC or has the smallest p-value most, stop when nothing improves; `step()` named, not run); how common it is (57 % of multiple-regression studies in three ecology and behaviour journals in 2004, Whittingham et al. 2006); the three AIC steps it would take on the lesson's candidates, computed and guarded, ending at „Posun mezi druhy“ like the lesson; five reasons the course does not recommend it, each tied to a source checked on 2026-11-26 by web search (abstracts and publisher pages, full texts not read): data dredging instead of an a priori set (Burnham and Anderson 2002, doi 10.1007/b97636); invalid tests and intervals from hidden multiple testing, inflated type I error in simulations with unrelated predictors (Mundry and Nunn 2009, doi 10.1086/593303; Heinze, Wallisch and Dunkler 2018, doi 10.1002/bimj.201700067); coefficients and R² biased upwards (Harrell 2015, doi 10.1007/978-3-319-19425-7); instability across data, direction and correlated predictors, with different models selected in different years for yellowhammer data (Whittingham et al. 2006, doi 10.1111/j.1365-2656.2006.01141.x); a single best model hiding competing models (Whittingham et al. 2006). Citations as inline DOI links, as in earlier skripta. Not used: the frequently quoted claim that stepwise gives too-small standard errors, which the search did not trace to a primary source.
- `_internal/.ai/authoring/terminology.md`: new row „výběr prediktorů“ (with „dopředný výběr prediktorů“ as the cautioned method); the L09 candidate-name row now lists all five names.
- `slovnik/glossary_data.yaml`: new entry `vyber-prediktoru` after `porovnani-modelu` (which now links to it); `source("R/render_slovnik.R")` regenerated `pojmy.yaml` and `docs/slovnik_pojmu.html` (exit 0; diff limited to the new entry).
- Skripta: „výběr prediktorů“ now uses the glossary call inside the bold. Render: HTML and 44-page PDF; the glossary definition appears in the HTML.

Skripta approved by Ondřej Mottl on 2026-11-26 („I approve the current version of Skripta“), as rendered (44 pages). Next: his review of the presentation.

## Deck alignment with the approved skripta (round 2)

Requested by Ondřej Mottl on 2026-11-26: a review round of the deck against the new skripta. Coordinator review of `Presentation/presentation.qmd` and the 55-slide render of 2026-11-23.

Gaps found (slide numbers of that render):

- G1 The deck still compares three candidates (16–19, 34–36, 40, 45–46, 51–52, 55); the null model and „Průměry druhů“ are missing, and the hidden code indexes the common line as `[1]` (slide 45 ΔAIC example, slide 35 label positions, slides 18–19 drawing).
- G2 No predictor-selection framing anywhere; slide 53 warns about automatic selection only in one sentence and does not name forward selection.
- G3 The hook (2) asks only „Mají stejně silné stromy různých druhů stejnou výšku?“; the motivation to predict height from diameter is missing, although the illustration already shows the tape and the sighting of the top.
- G4 No confidence band on the common line (11).
- G5 Slide 23 names the null model only as „model s jediným průměrem“; it is not shown as `vyska ~ 1`, slope 0, intercept = mean; slide 24 does not say that SS_total is the RSS of the null model and the largest RSS of a least-squares line.
- G6 Slide 27 does not explain R² = 0 and R² = 1; slide 30 says that `Multiple R-squared` is the same number but does not show where it is in the output.
- G7 Slide 12 lists only three known parts of `summary()`; the residual standard error and the F-test against the null model (L07) are not named.
- G8 No overview of the ways to judge candidates (by eye, R², adjusted R², AIC as a different approach).
- G9 The synthesis table (46) has no ΔAIC column.
- G10 Text: slide 9 note „pomáhala odhadnout objem“ (prediction); title-slide note „tři kandidátní modely“.

### Presentation amendment, round 2

Status: proposed 2026-11-26 before drafting; approved by Ondřej Mottl on 2026-11-26 („I approve the deck amendment“), no revisions requested. The deck grows from 55 to 57 slides (two new slides). Candidate names and order as in the skripta.

| Slide | Change | Gap |
|---|---|---|
| 1 (notes) | „tři uspořádání tyček, tedy kandidátní modely“ without the number. | G10 |
| 2 „Co vlastně na stromě měříme?“ | Data panel adds „průměr kmene změříme pásmem za pár sekund, výšku jen když vidíme vrchol“; fragment question becomes „Stačí k predikci výšky průměr kmene, nebo potřebujeme znát i druh?“ (left open); notes link the illustration (tape vs. sighting the top) to the motivation. | G3 |
| 7 „Výsledky učení“ | Outcome 4 as in the skripta („…včetně modelů s určitým prediktorem a bez něj…“). | G2 |
| 9 (notes) | „pomáhala predikovat objem dřeva“. | G10 |
| 11 „Jedna společná přímka pro všechny druhy“ | 95% band as two dashed lines (hidden `predict(..., interval = "confidence")`), one line under the figure: „Pás = nejistota střední výšky · 50 z 63 stromů leží mimo něj“ (computed). | G4 |
| 12 „Co už umíme přečíst ze summary()?“ | Strip „Známe“ adds „residuální SD · F-test proti nulovému modelu“; a second fragment strip „Nové: Multiple R-squared · Adjusted R-squared“. | G7 |
| 15 „Jaké jiné přímky…“ | Pair prompt adds „A potřebujeme průměr kmene vůbec?“. | G1 |
| 16 → „Pět modelů vyjadřuje pět biologických představ“ | Five glyphs (horizontal line, rising line, three horizontal lines, three parallel lines, three different slopes) with formulas `vyska ~ 1`, `~ prumer`, `~ druh`, `~ prumer + druh`, `~ prumer * druh` and one short idea each; footnote „`1` = model bez prediktoru (nulový model)“; L08 key and takeaway stay. | G1 |
| 17 „Všech pět modelů odhadneme ze stejných 63 stromů“ | Code for the five models in two columns (three and two models). | G1 |
| 18–19 | Five panels (3 + 2) with RSS in the strip titles; the vote gets five options A–E; slide 19 adds „Modely bez průměru kmene zůstávají daleko od bodů.“ | G1 |
| 23 „Je přímka lepší než jediný průměr?“ | Text becomes „Nulový model `vyska ~ 1`: jediný koeficient = průměr 25,3 m · vodorovná přímka se sklonem 0“ (computed). | G5 |
| 24 „Jak velké jsou rozdíly výšek kolem průměru?“ | Fragment strip: „Celkový součet čtverců = RSS nulového modelu. Větší RSS odhadnutá přímka mít nemůže.“ | G5 |
| 27 „Zachycený podíl se jmenuje R²“ | Fragment with the two limits: „R² = 0: RSS = celkový součet (nic lepšího než nulový model) · R² = 1: RSS = 0 (všechny body na přímce)“. | G6 |
| 30 „Dává summary() stejné R²…?“ | The last three lines of the `summary()` output shown verbatim with `Multiple R-squared: 0.7678` highlighted, then `$r.squared` as now. | G6 |
| 34–35 „R² po přidání členů neklesne“ | Plot of five models with the two nested chains drawn as lines (1→2→4→5 and 1→3→4); table k/RSS for five; fragment: „Průměry druhů mají víc koeficientů než společná přímka, a přesto nižší R²: pravidlo platí jen pro **vnořené modely**.“ The vote on 34 stays on the chain `prumer → + druh → * druh`. | G1 |
| 36 „Které koeficienty…?“ | Three cards stay; one line adds „Jediný průměr: jen `(Intercept)` · Průměry druhů: `(Intercept)` + 2 rozdíly druhů“. | G1 |
| 39 | One line: „Průměry druhů: adjustované R² jen 0,020.“ (computed). | G1 |
| 40 → „Co už o pěti modelech víme?“ | Bullets adapted (R² favours the most flexible nested model; adjusted R² favours posun mezi druhy; models without diameter far behind). | G1 |
| new after 42 „Jak kandidáty posoudit?“ | Four-row table as in the skripta (okem · R² · adjustované R² · AIC; what each judges; whether it accounts for complexity), with AIC introduced as a different approach based on likelihood; leads into 43. | G8 |
| 45 ΔAIC | Five rows; the worked example on „Společná přímka“ selected by name. | G1 |
| 46 synthesis | Five rows and a ΔAIC column; prompt adds „A co modely bez průměru kmene?“. | G1, G9 |
| new after 47 „Výběr modelu je i výběr prediktorů“ | Pair prompt „Které dvojice modelů se liší jen jedním prediktorem? Co z nich plyne?“; fragments read the pairs from the table: průměr kmene AIC −90/−94; druh sám +0,69, s průměrem −3,20; interakce +2,83 (computed, guarded); takeaway „Přínos prediktoru závisí na ostatních prediktorech v modelu“; **výběr prediktorů** bold. | G2 |
| 51 | „Z pěti kandidátů vybíráme model ____…“. | G1 |
| 52 | Panel adds „potřebuje průměr kmene i druh“; limitation „vybírali jsme jen z pěti kandidátů“. | G1 |
| 53 „Jak porovnávat modely bez automatického hledání?“ | Step 3 names models with and without a predictor; the warning box becomes „Dopředný výběr (`step()`) je běžný, ale…“ with four short reasons (rozhoduje algoritmus, ne otázka · neplatné p-hodnoty a intervaly · nadsazené odhady a R² · nestabilní výsledek) and the sources in a footer (Whittingham a kol. 2006; Mundry a Nunn 2009). | G2 |
| 54 „Co si odnést“ | New bullet: „Výběr modelu je i výběr prediktorů: porovnáváme modely s prediktorem a bez něj.“ | G2 |
| 55 | „Všechny tři kandidáty s průměrem kmene jsme kreslili jako přímky…“. | G1 |

Not changed: PollsLive (3–6), illustrations and their slots, the diagnostics part (48–50). Speaker notes are updated wherever the visible copy changes.

### Round-2 deck changes (`Presentation/presentation.qmd`, 2026-11-26)

Every row of the round-2 amendment implemented; the deck has 57 slides. Offline renders with `R/render_presentation.R` (R 4.5.1, offline PollsLive client from the verified cache); all new and changed slides inspected as images and iterated until nothing overflowed.

- New numbering: 1–42 as before; new 43 „Jak kandidáty posoudit?“; old 43–46 → 44–47; new 48 „Výběr modelu je i výběr prediktorů“; old 47–55 → 49–57. Deviation from the amendment: the predictor-selection slide sits directly after the synthesis table (old 46) instead of after the jury slide (old 47), so that „Proto vybraný model ještě zkontrolujeme“ still leads straight into the diagnostics section.
- Hidden code: `list_kandidati` is a named list of the five models; every lookup that used row positions now uses names (`vec_r2`, `vec_k`, `vec_r2_adj`, `vec_aic`, `vec_delta_aic`); `vec_modely_bez_druhu` and `vec_modely_s_prumerem` drive the one-line drawing and the R²/adjusted-R² plot of the diameter chain.
- Guards added: trees outside the band; both nested chains non-decreasing and the species model with more coefficients but lower R²; species model adjusted R² < 0,05; rankings stated on the synthesis slide; signs of the five pair differences on the predictor-selection slide; the last lines of `summary()` contain `Multiple R-squared`.
- Layout: legend of the five-panel figures in the empty sixth cell (ggplot2 4.0.2 `legend.position = "inside"`); glyph slide with `.nostretch` (auto-stretch had shrunk the figure to the leftover height) and the two note lines merged; smaller tables on 35, 43 and 47; the copied `summary()` lines on 30 keep R's decimal point (`OutDec` reset locally); y-axis breaks of the R² chain plot at 0,2 steps.
- Not verified: HTML fragment states, live PollsLive slides.

Independent re-review (same `vision-corrector.md` subagent, Sonnet at medium effort): every amendment row implemented and consistent with the skripta, no stale three-model assumption in the source, guards cover the claims, interaction cadence holds; ready for the owner's review. One medium item and five low items. Fixed: slide 19 RSS figure enlarged to full width (`.nostretch`, 11 × 4,3 in) with a shorter question line; `Multiple R-squared` highlighted on 30; slide 47 centred with a smaller answer line; slide 55 steps 3–5 shortened so the list clears the footer. Left as is (low): empty lower part of 40 and 48 (both already centred stacks), the wrapped `~ prumer + druh` on 16, the smaller five-panel figure on 18 (it only shows the panels before the vote). Final offline render: 57 slides; slides 19, 47 and 55 re-inspected.

### Presentation human review, round 1 (Ondřej, 2026-11-26)

Comments on the 57-slide deck (phone sheets of the 17:14 render):

1. The retrieval questions (PollsLive, slides 4–6) need hard mental arithmetic; use easier values. Students who do not remember L08 in detail need more context in the questions.
2. The dataset needs a better introduction, as in the skripta.
3. Slide 35 looks strange.
4. Slide 39 is missing models.

Changes 3 and 4 fix existing figures and are made directly; 1 and 2 change approved quiz content and add a slide, so they need approval first (exact-question gate in `.ai/authoring/pollslive.md`).

- 35 „R² po přidání členů neklesne“: one panel per nested chain („Řada přes společnou přímku“, „Řada přes průměry druhů“), each a rising line, with `k` under each model name; no line jumps over another model any more. Table and text unchanged.
- 39 „Adjustované R² po přidání interakce klesne“: full-width figure with two panels: all five models with both measures on the 0–1 scale (shaded band = range of the detail), and the existing detail of the three models with the diameter. Text below; the species line now gives both values (R² 0,051, adjusted 0,020). New guard: R² rises and adjusted R² falls from Posun mezi druhy to Různé sklony.

#### Proposed amendment (approved by Ondřej, 2026-11-26: „I approve both“, no revisions)

**A. Retrieval questions.** Same three concepts, option IDs and key positions (D, A, C), so the course-wide balance does not change. Evidence shows rounded values; every keyed answer is rounded from the exact model and checked by a guard in `R/render_pollslive_assets.R`. Each question opens with one sentence of L08 context.

| | Question text | Options (keyed answer bold) | Evidence change |
|---|---|---|---|
| Q1 | „Minulá lekce, modří krabi: zadní šířku krunýře jsme modelovali délkou krunýře a pohlavím s interakcí, takže samci mají vlastní sklon. Jaký je podle modelu rozdíl zadní šířky samec − samice při délce krunýře 40 mm?“ | asi +2 mm · asi −0,1 mm · asi +7 mm · **asi −3 mm** | Coefficient card with 2 decimals (0,71; 0,41; 1,97; −0,12); subtitle adds „100 modrých krabů“. 1,97 + 40 × (−0,12) ≈ 2 − 4,8 ≈ −3 mm; exact −3,01 mm. Both sexes were measured at 40 mm (samice 14,7–40,9 mm, samci 16,1–47,1 mm). |
| Q2 | „Minulá lekce: délku krunýře krabů dvou barevných forem jsme modelovali formou a pohlavím s interakcí (forma * pohlavi). Referenční skupinou byly modré samice. Jakou hodnotu má koeficient formaoranžová:pohlavisamec?“ | **asi −5 mm** · asi −1 mm · asi +4 mm · asi +7 mm | Group means labelled in whole mm (28, 32, 35, 34). (34 − 35) − (32 − 28) = −1 − 4 = −5 mm; exact −4,84 mm. |
| Q3 | „Minulá lekce: objem dřeva 31 pokácených stromů jsme modelovali průměrem a výškou kmene s interakcí (prumer_cm * vyska_m), takže přírůstek objemu na 1 cm průměru závisí na výšce stromu. Co platí o tomto přírůstku u stromu vysokého 40 m?“ | Asi +0,13 m³ na 1 cm; vzorec platí pro každou výšku. · −0,065 m³ na 1 cm; to je koeficient prumer_cm. · **Asi +0,13 m³ na 1 cm; 40 m je ale mimo data.** · Nelze ho spočítat; u dvou numerických prediktorů sklon nemá smysl. | Coefficient card with 3 decimals (1,965; −0,065; −0,121; 0,005); ranges kept. −0,065 + 40 × 0,005 = −0,065 + 0,2 ≈ +0,13; exact +0,132. Measured heights 19,2–26,5 m. |

Explanations follow the same arithmetic and name the exact value. Consequences: `pollslive/quiz.json`, the three images, their pinned hashes in `R/verify_pollslive_assets.R` and the provenance strings change. The registered poll has never been opened, so no responses are affected; it must be re-synchronized after the push, and the `_pollslive` activation PR (already needed) then pins the new checksums.

**B. Dataset introduction.** New slide after 9, before „Jak se výška mění s průměrem kmene?“, carrying the checks from the skripta that the deck skips:

- Title „Můžeme rozdíl mezi druhy oddělit od průměru kmene?“; left a strip plot of trunk diameter by species (species colours and shapes as elsewhere).
- Pair prompt: „Co by se stalo, kdyby měl každý druh jen tenké, nebo jen tlusté kmeny?“
- Fragments: the diameter ranges of all three species overlap (computed, about 5–74 cm), so species are compared at the same diameter; without the overlap the species difference could not be separated from the diameter (as with correlated predictors).
- Box: each tree appears once; the documentation does not say how the trees were selected, so they are treated as independent observations, judged from data collection, not from a graph.
- Notes: values are plausible (no negatives, no unit error); the table also holds leaf area and branch mass, not used today.

Slide 9 keeps its content. Illustration slots in `Presentation/Materials/GENERATED_IMAGES.md` get the new slide numbers in the same pass.

#### Round-1 deck changes (2026-11-26)

The deck has 58 slides: new 10 „Můžeme rozdíl mezi druhy oddělit od průměru kmene?“; old 10–57 → 11–58, so the redrawn R² slides are now 36 and 40.

- Quiz: `pollslive/quiz.json` carries the approved texts, labels and explanations, with new alt texts and provenance (rounding stated). `R/render_pollslive_assets.R` prints 2 / 0 / 3 decimals and guards each keyed answer and distractor for both the rounded and the exact values (40 mm inside both sexes' lengths, 40 m outside the measured heights). The three images were re-rendered with that script; their new SHA-256 values are pinned in `R/verify_pollslive_assets.R`. `node pollslive/validate.mjs` passes; key positions unchanged (Q1 D, Q2 A, Q3 C), so the course-wide distribution is unchanged and no image carries option letters.
- Slide 10: strip plot of trunk diameter by species, pair prompt, overlap 6–70 cm computed from the data (guard: shared range wider than 50 cm, no duplicated rows, positive measurements), independence box; speaker notes with the expected answer, plausibility and the unused columns.
- Slides 36 and 40 as described above; on 40 the legend sits in the empty part of the full panel and the text row is compact, with the panel-result fragment first.
- `GENERATED_IMAGES.md`: illustrations now on slides 1, 2, 43, 50 and 58.

Independent review (`changes-reviewer.md`, Sonnet at medium effort: a bounded check of three questions and three slides): no high findings. Fixed: the Q3 explanation now shows the rounded sum honestly („= +0,135, z nezaokrouhlených koeficientů +0,132, tedy asi +0,13“); guards added for the in-range slopes it names (+0,03 at 20 m, +0,06 at 25 m); slide 10 says „společný rozsah průměru všech tří druhů je 6–70 cm“, so it does not seem to contradict the 4,8–73,7 cm on slide 9. The asset script was re-run with the new guards: it passes, and the three images are byte-identical to the pinned hashes. Left as is: 40 mm lies just inside the female lengths (maximum 40,9 mm), which is true and guarded; the y-axis labels of slide 40 (1,00/0,75) differ from slide 36 (1,0/0,8), because the shared scale must also serve the detail panel; the stray „: Asi …“ line in the offline answer box is the upstream generator issue P13.

### Presentation human review, round 2 (Ondřej, 2026-11-27)

Comment: „Q3 - the student cannot know that 40m is outside of the data - this info is NOT in the question“. The range was only in the subtitle of the evidence image.

Revision requested by Ondřej:

- Q3 text states the measured heights: „Minulá lekce: objem dřeva 31 stromů vysokých 19,2–26,5 m jsme modelovali průměrem a výškou kmene s interakcí (prumer_cm * vyska_m), takže přírůstek objemu na 1 cm průměru závisí na výšce. Co platí o tomto přírůstku u stromu vysokého 40 m?“ Options, key (C) and evidence image unchanged. A first attempt added the range as a separate sentence; the static slide then overflowed and cut off the answer box, so the range moved into the first sentence („pokácených“ and the closing „stromu“ dropped).
- Q3 explanation shortened to fit, since the range is now in the question: „Sklon průměru závisí na výšce: −0,065 + 40 × 0,005 = −0,065 + 0,2 = +0,135, z nezaokrouhlených koeficientů +0,132, tedy asi +0,13 m³ na 1 cm. Stromy vysoké 40 m ale v datech nebyly, takže číslo je extrapolace, odhad mimo pozorované výšky. Uvnitř dat vychází sklon asi +0,03 (20 m) až +0,06 (25 m).“

Ondřej approved this Q3 wording on 2026-11-27 („I approve the Q3 wording“) and added: „"−0,065 + 0,2" is still prety hard head math“.

Revision for easier arithmetic (exact wording approved by Ondřej, 2026-11-27: „I approve the Q3 wording“, no revisions; he saw the full question, options, key, explanation and alt text): the height becomes 13 m, below the measured heights, where the rounded coefficients cancel exactly. Question text as approved except „… u stromu vysokého 13 m?“. Options (keyed bold, positions and IDs unchanged): Asi 0 m³ na 1 cm; vzorec platí pro každou výšku. · −0,065 m³ na 1 cm; to je koeficient prumer_cm. · **Asi 0 m³ na 1 cm; 13 m je ale mimo data.** · Nelze ho spočítat; u dvou numerických prediktorů sklon nemá smysl. Explanation: „Sklon průměru závisí na výšce: −0,065 + 13 × 0,005 = −0,065 + 0,065 = 0 (přesně −0,001). U stromu vysokého 13 m by tak tlustší kmen nepřidal téměř žádné dřevo, což je nevěrohodné. Je to extrapolace, odhad mimo pozorované výšky: nejnižší strom měřil 19,2 m. Uvnitř dat vychází sklon asi +0,03 (20 m) až +0,06 (25 m).“ The evidence image is unchanged.

`R/render_pollslive_assets.R` guards the stated range (rounded to 0,1 m: 19,2 and 26,5) and, for 13 m, the exact slope (−0,001), the exact cancellation of the rounded coefficients and that 13 m lies below the lowest tree. The script passes and the images stay byte-identical to the pinned hashes; `node pollslive/validate.mjs` passes. `quiz.json` changed, so the input checksum changes again; the poll still needs re-synchronization and the activation PR as listed below.

### Presentation human review, round 3 (Ondřej, 2026-11-27)

Comments and changes (slide numbers of the 58-slide deck):

- Slide 11 „Jak se výška mění s průměrem kmene?“: x-axis title „Průměr kmene (cm)“ instead of „Průměr kmene ve výšce 1,3 m (cm)“, because „výška“ in the diameter label confused. The shared base plot also feeds slides 12 and 16; all other deck figures already used „Průměr kmene (cm)“. Slide 9 still explains that the diameter is measured at 1,3 m.
- „I hate using "·" as separator. It is very confusing“: every „·“ separator in the deck replaced (footers, slide text, card titles, answer options and the facet titles of the four-rotations figure) with commas, semicolons, „a“ or a line break. Answer options now read „**A)** …“. The PollsLive evidence images still carry three „·“ in their subtitles; changing them needs re-rendered images, re-pinned hashes and exact-question approval, so they were left for Ondřej to decide.
- Slide 17 „Pět modelů vyjadřuje pět biologických představ“: one schema per column (one figure per model, same look), each column with its formula and description uncovered one by one; the footnote reads „Odezva je vždy `vyska`; `~ 1` je model bez prediktoru (nulový model). Z minulé lekce: …“.
- Slide 33 „Co R² popisuje a na co nestačí?“: the „R² neříká“ card appears after a click.
- Slide 37 „Které koeficienty jednotlivé modely odhadují?“: Ondřej chose „whole card = name included“ (asked 2026-11-27). The matching question is dropped; the three cards appear one by one with model name and number of coefficients (společná přímka, posun mezi druhy, různé sklony), then the line about the other two models.
- Slide 38: title „Jak R² upravit za počet koeficientů?“; formula text „úprava za počet pozorování a koeficientů“.
- Slide 40 „Adjustované R² po přidání interakce klesne“: the two panels are separate plots; the left one (all five models, legend) is visible, then „Průměry druhů: …“, then the detail panel with „Dva sklony navíc zlepšily R² jen o 0,004.“, then the panel-result. Speaker notes say the detail appears after a click.
- Slide 38's word equation then overflowed the right edge („počet pozorování“ is longer); it now sits in `.text-size-smaller` and fits.

Independent review (`changes-reviewer.md`, Sonnet at medium effort: a bounded check of the changed slides, the separator sweep, Q3 and its guards; the reviewer could not open the PDF, so the visual checks were done by the authoring assistant on the 2026-11-27 renders): no high findings. Fixed: the five-model footnote is now a fragment after the fifth model (it explained models not yet shown); `nakreslit_glyf()` and `nakreslit_miry()` keep 80-character lines and return explicitly; `R/render_pollslive_assets.R` also guards the two coefficients that Q3 quotes (−0,065 and 0,005), and its in-range slope guards were wrapped. The asset script passes and the images stay byte-identical. Left as is: `vec_modely_bez_druhu` and `vec_modely_s_prumerem` are defined on the five-model slide but first used later (pre-existing, not from this round); the shorthand formulas `~ prumer` and `~ druh` on that slide (pre-existing design; full names follow on the next slide). After the fixes the deck was rendered again (2026-11-27 09:42, 58 slides), and the click-by-click states of slides 17, 33, 37 and 40 were exported from the HTML with DeckTape (`--fragments=true`, headless) and checked: each step appears in the intended order without overflow. Raised with Ondřej, because they touch approved Q3 wording: the explanation's „+0,03 (20 m)“ is the exact-coefficient value, while the card's rounded coefficients give 0,035 (at 21 m both routes give 0,04); and Q3 says „výškou kmene“ where L08 says „výška stromu“.

Ondřej approved both Q3 changes on 2026-11-27 („I approve both Q3 changes, but don fix the quiz images“): the text now reads „… jsme modelovali průměrem kmene a výškou stromu s interakcí (prumer_cm * vyska_m) …“ and the explanation ends „Uvnitř dat vychází sklon asi +0,04 (21 m) až +0,06 (25 m).“ The asset script guards the 21 m and 25 m slopes from both the exact and the rounded coefficients; it passes and the images stay byte-identical. Decision: the „·“ in the three evidence-image subtitles stays; the images are not changed.

### Deck approval

Ondřej approved the deck on 2026-11-27 („I approve the current version of the deck“): offline render 2026-11-27 09:54, 58 slides, including the PollsLive retrieval questions as in `pollslive/quiz.json`.

## Exercise and Moodle alignment with the five candidate models

Two read-only checks (Sonnet at medium effort, one for the exercise and one for the Moodle draft) compared both with the approved skripta and deck; the coordinator recomputed the five-model values from `data/allometrie_stromu.csv` (k 1/2/3/4/6; R² 0/0,768/0,051/0,793/0,797; adjusted R² 0/0,764/0,020/0,782/0,779; AIC 488,62/398,64/489,31/395,44/398,27; ΔAIC 93,18/3,20/93,87/0/2,83; AIC differences of the predictor pairs: diameter −89,98 without and −93,88 with species, species +0,69 without and −3,20 with diameter, interaction +2,83).

Plan approved by Ondřej on 2026-11-27 („I approve all recommended options, start with the exercise“):

- Exercise: five models throughout with the deck's names and objects; learning outcome 4 in the skripta wording; U02 worked example fits `mod_nulovy` and `mod_spolecny`, students fit `mod_druh`, `mod_aditivni`, `mod_interakce` and check `nobs()` for all five; five-row tables in U04–U06 with the R² rule restricted to nested models and adjusted R² as „úprava za počet pozorování a koeficientů“; a short block on choosing predictors before U08 and a U08 question on which predictors the model needs, with one sentence that `step()` is not used; N08 selects rows by name; N09 expected 63/63/62/62/62 rows; „pět“ in U07, N07, N14; N03 coefficient counts 1, 2, 3, 4, 6; should-align items (`summary()` pointer and `deviance(mod_nulovy)` check in U04, overlap of diameter ranges in the data notes, closing self-check on predictors). Timing countermeasures: null model in the worked example; hand calculation of RSS, R² and adjusted R² for one model only; U06 skeleton with model names, n and k filled in; U03 keeps the three diameter models and the two horizontal-line models move to a new optional N21; estimate about 95–105 min. Transfer tasks N17–N19 use all five candidates.
- Moodle: (M1) lesson model names where the groups are species, generic „Průměry skupin / Posun mezi skupinami“ elsewhere; (M2) the four new families `vyber-prediktoru`, `nulovy-model`, `r2-vnorene`, `obhajoba-zaver` plus one U1 reading item; (M3) `adj-r2-vypocet` prints the factor (n − 1)/(n − k), so it takes two steps; (M4) `osnova_lekci.md` gets the skripta wording of the L09 candidate-set outcome. Builder, 13 families and knowledge file as proposed; all variants rerolled; then build, pattern checks, ablation, independent key review and owner approval.
- Order: exercise first, then the Moodle bank.

## Open items

- Exercise `Exercises/cviceni.R`: aligned with the five candidate models on 2026-11-27 (details, validation and independent review in `2026-10-19-exercise-polish-blueprint.md`, section „Five-model alignment 2026-11-27“); approved by Ondřej on 2026-11-27 („I confirm the exercise“) without a timing countermeasure (reviewer estimate 90–105 minutes without Příprava).
- `_internal/osnova_lekci.md`: L09 outcome on the candidate set now carries the skripta wording (M4, done 2026-11-27, uncommitted on `_internal` main).
- Moodle alignment, first pass (2026-11-27): 111 questions, build passes (U1 30, U2 43, U3 38); new families `delta-cteni`, `rss-cteni`, `nulovy-model`, `r2-vnorene`, `vyber-prediktoru`, `obhajoba-zaver`; knowledge file updated, `check_knowledge_file.R` fails only on the `built_from` stamp (restamp after release). Ablation gate (Sonnet solver at medium effort): six data families above 0,40 (`aic-poradi` 0,60, `delta-cteni` 0,50, `rss-cteni` 0,50, `pridani-clenu` 0,73, `r2-vnorene` 1,00, `obhajoba-zaver` 1,00). Independent key review (`question-reviewer.md`, Sonnet at high effort): 109 of 111 solved to the key, all computable keys correct; 3 blockers (`cook-cteni-v1` barely visible bar, `vyber-prediktoru-v4` statement contradicting the lesson, wrong „dva sklony“ feedback in `vyber-prediktoru-v5`), 8 major (hand arithmetic in `adj-r2-vypocet`, `delta-aic-vypocet`, `nulovy-model`, `vyber-prediktoru`; form cue in `kandidati-biologie`; extreme-point shortcut and near-ties in `rss-prispevek`; ambiguous arch figures; wording-decided statements; inconsistent `nulovy-model` steps; repeated answer in `nejlepsi-z-tabulky`). Both reports went to the drafting subagent as one fix round.
- Moodle, second pass (2026-11-27): 106 questions (U1 30, U2 43, U3 33); `adj-r2-vypocet` is a two-blank cloze with one easy step per blank; subtractions borrow-free; `nulovy-model` one step in every variant; arch figures only from the tree data (`diagnostika-oblouk`, `obhajoba-zaver` 3 variants each); `rss-prispevek` runner-up margin 20 % (25 % left too few scenarios); no contexts where the numeric predictor does not help (they would show negative adjusted R²). Second ablation run (fresh solver): six families above 0,40 (`aic-poradi` 0,67, `diagnostika-oblouk` 0,56, `obhajoba-zaver` 1,00 because the options printed both AICs, `r2-vnorene` 0,50 because of logically fixed thresholds, `tabulka-cteni` 0,44, `vyber-prediktoru` 0,50 because of linked statements). Second key review (fresh reviewer): 106 of 106 keys correct, no blockers, 10 should-fix points (thresholds, a false „vždy“ in `aic-poradi` feedback, rounding tolerance in `rss-cteni`, `kandidati-biologie` duplicate and form cues, near-ties in `rss-prispevek`, repeated answers in `cook-cteni` and `nejlepsi-z-tabulky`, a funnel figure, a key in `pridani-clenu` that conflicts with ΔAIC near 0). Second fix round sent.
- Moodle, third pass (2026-11-27): 105 questions (U1 30, U2 42, U3 33). Third key review (fresh reviewer): 105 of 105 keys correct, no blockers; 2 should-fix (four R outputs printed verbatim by two families each, so one family's key is readable in another; near-ties in `rss-prispevek` v2) and 7 minor. Third ablation run: 8 families above 0,40, but part is single-run noise: `porovnani-odvozeni` scored 0,12 and 0,60 on identical questions in runs 2 and 3; five families fail in every run (`aic-poradi`, `r2-vnorene`, `vyber-prediktoru`, `obhajoba-zaver`, `diagnostika-oblouk`). Decision by Ondřej (2026-11-27, chosen option „Fix 5, average two runs“): fix the five consistently failing families and the review points, then judge each data family on the mean score of two independent solver runs (a departure from the guide's single run, decided for this bank because 3–5 variants per family make one run too noisy); send the compact preview after these fixes.
- Moodle, fourth pass (2026-11-27): 109 questions (U1 30, U2 46, U3 33; `vyber-prediktoru` retagged U2). `obhajoba-zaver` and `diagnostika-oblouk` use the tree data plus four simulated contexts labelled „Modelová (simulovaná) data“ so that the arch no longer follows the dataset; each of the 13 table-printing families draws its own subsamples (no table printed verbatim in two families). Two independent ablation runs (Sonnet at medium effort), judged on the mean: three data families above 0,40 (`nejlepsi-z-tabulky` 0,81/0,25, the first gap's key is „Posun“ in every variant; `pridani-clenu` 0,47/0,47, two options excluded by concept and form; `r2-vnorene` 0,50/0,38, thresholds of statements 2 and 3 adjacent and logically linked); `aic-poradi`, `vyber-prediktoru`, `obhajoba-zaver`, `diagnostika-oblouk` and `porovnani-odvozeni` now pass. Fourth key review (fresh reviewer, Sonnet at high effort): 109 of 109 solved to the key, no blockers; 9 should-fix (stems saying „třech“ with two groups in four variants; arch status fixed per simulated context; „Posun“ always lowest AIC in `obhajoba-zaver`; form cues in `aic-podminky`, `kandidati-biologie`, `r2-vyklad`, `tri-miry-shoda`, `pridani-clenu`; largest square always the highest point in `rss-prispevek`; ΔAIC ≈ 2,0 in three of five `delta-aic-vypocet` variants; repeated orders in `aic-poradi`; repeated key text in `tri-miry-shoda`) and 7 minor. Decisions by Ondřej (2026-11-27): full fourth fix round (all three ablation failures, should-fix 1–8 and the minor points; finding 9 left); keep the simulated contexts, with an arch build and a no-arch build for each context so that the context does not predict the answer, and biologically plausible fitted values. Fourth fix round sent to the drafting subagent.
- Moodle, fifth pass (build 2026-11-27 19:56): 107 questions (U1 29, U2 45, U3 33), no build warnings; `aic-poradi`, `nejlepsi-z-tabulky`, `rss-prispevek` and `r2-vnorene` have 4 variants (the data allow only four admissible orders in `aic-poradi`). Coordinator spot-check of the build: number words match the listed groups in all 15 stems with a group list; `delta-aic-vypocet` answers 12,1/11,1/13,7/4,0/10,0; four distinct answer pairs in `nejlepsi-z-tabulky` and four distinct orders in `aic-poradi`; `pridani-clenu` outcomes 2/1/2 over three options of one form; mixed truth patterns in `r2-vnorene`. Simulated data went beyond the earlier decision: `r2-vnorene` uses simulated contexts in 3 of 4 variants, and `diagnostika-oblouk` and `obhajoba-zaver` no longer use the tree data (all variants simulated, each context in an arch and a no-arch build). Decision by Ondřej (2026-11-29, chosen option „Accept, run checks“): keep the bank as built. Two ablation runs and a fifth key review started.
- Moodle, fifth-pass checks (2026-11-29): two ablation runs (Sonnet at medium effort); every data family passes on the mean except `diagnostika-oblouk` (1,00 and 0,47, mean 0,74); `nejlepsi-z-tabulky` 0,25, `pridani-clenu` 0,10 and `r2-vnorene` 0,06 now pass. The coordinator found no cue in the five `diagnostika-oblouk` stems (biology does not predict the key, option order and length vary); after the two concept distractors are excluded the item is binary (arch or no arch), and a pure coin flip scores about 0,34. Fifth key review (fresh reviewer, Sonnet at high effort): 107 of 107 solved to the key, no blockers; 5 should-fix (form cues in `r2-vyklad`, `kandidati-biologie` v2 and v4, `aic-podminky` v3 and v4; the „hlasování“ decoy and a key sentence repeated in 3 of 5 variants in `tri-miry-shoda`; simulated contexts in `aic-poradi` v1 and v3) and 8 minor. Decisions by Ondřej (2026-11-29): send the compact preview now and run one final round with his review comments and the should-fix points together; accept `diagnostika-oblouk` as an exception to the ablation gate, because the failure comes from the binary structure, not from a cue in the text; extend the approval of labelled simulated contexts to `aic-poradi`. Compact preview of the 19:56 build sent to Ondřej.
- Moodle, Ondřej's preview comments (2026-11-29): (1) `kandidati-biologie` v1 and v3: the „Všechny možné kombinace“ distractor is wrong for the wrong reason, because with two predictors the key's five models are all combinations too; rewrite it as an automatic search over many other recorded variables. (2) `rss-prispevek` v1: the largest square (about 1 930 g below the line) and the numerically highest residual (about 1 500 g above it) are too close to tell apart by eye. Decision by Ondřej: stricter thresholds only, no residual segments (largest |residual| at least 1,6 times its runner-up, second target at least 1,4 times), applied to the whole family; these were his only comments. Final round started on 2026-11-29: these two comments, should-fix 1–4 and the minor points of the fifth key review; then rebuild, two ablation runs and a key review.
- Moodle, rounds 6–8 (2026-11-29 to 2026-11-30; details per round in `_internal/moodle/ideas/L09_brainstorm.md`): round 6 kept the simulated contexts of `rss-prispevek` with planted observations, so the two target residuals are the only isolated points; it fixed the slope direction of each simulated context by its biology, rewrote the wrong options of four families in the register of the key and removed „vysvětl*“ from `r2-vyklad`. Packet 7 (108 questions): two ablation runs (Sonnet at medium effort) pass on the mean in every data family (`cook-cteni` 0,40 the highest); key review (Sonnet at high effort) without blockers. Rounds 7 and 8 changed text only (no data, key or selection): hedges, numbers and option lengths of the wrong options, grammar of the „nezachyceno“ option, and feedback that matches each residual plot. Narrow key check of the 18 variants touched in round 7 (Sonnet at high effort): 18 of 18 solved to the key, no blockers, 6 minor points, all fixed in round 8; the coordinator checked the round-8 build against the round-7 one (no key changed). Decisions by Ondřej (2026-11-30): the pupal-mass slope direction stays as it is; the cue between „pět kandidátních modelů“ in other stems and the „Pět modelů“ key of `kandidati-biologie` is accepted.
- Moodle approval: Ondřej approved the round-8 bank as final on 2026-11-30 (build 2026-11-30 12:01:12, 108 questions, U1 29, U2 46, U3 33). Committed and pushed to `_internal` main as `f87c163` (authorized by Ondřej: „commit“, „push“); the generated XML is git-ignored and stays local for the import. Import into Moodle by Ondřej after teaching.
- Synchronized deck render (2026-11-29 21:42, authorized by Ondřej: „Render then commit“): `POLLSLIVE_RENDER_MODE=sync`, R 4.5.1 first on PATH and a `safe.directory` exception for the pinned client cache set only for the render process (cache HEAD verified as `17a62da`, working tree clean); global Git settings unchanged. PollsLive sync run 46307731345 succeeded (request `4cd22b55-5911-4232-b9a3-ef7b249d8e01`, source `a0ffb84`, input checksum `1de78ccf…`); the poll is published with voting closed and public results off. 58 slides; `Presentation/presentation.html` and `docs/index.html` (identical) now carry the QR join slide and the results slide „Jak odpovídala skupina?“; the static PDF has the same size as the approved offline render; no theme file changed. Two earlier attempts stopped before rendering or dispatch: Git refused the cache because `D:\GITHUB` is owned by an older account SID, and the `Rscript` on PATH (4.6.2) lacked the lesson library.
- Done: commit and push of the quiz changes (`a0ffb84`), sync render (2026-11-29); lesson PR [L09#14](https://github.com/CUNI-NATUR-Biostatistics/L09/pull/14) merged on 2026-11-29 (`71b34ec`); `_pollslive` activation PR [_pollslive#22](https://github.com/CUNI-NATUR-Biostatistics/_pollslive/pull/22) merged on 2026-11-29; release `L09-v1.4.0-20261129` published on 2026-11-29; Moodle bank approved and pushed (`_internal` `f87c163`, 2026-11-30). PollsLive retest on 2026-11-30 before the lecture: the participation page loads; whether voting was open could not be confirmed from the page HTML, so Ondřej was asked to check it on his phone without voting. The scheduler closes the poll at 20:15.
- Remaining, each needs separate authorization: restamp `built_from` in `_internal/moodle/knowledge/L09.yaml` to `L09-v1.4.0-20261129` (the only failure of `check_knowledge_file.R L09`); commit of `_internal/osnova_lekci.md` (M4); Moodle import by Ondřej after teaching.
