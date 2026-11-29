# L09 exercise polishing blueprint

## Scope

- Artifact: `Exercises/cviceni.R`; addendum to [the approved exercise blueprint](2026-10-08-exercise-blueprint.md), which remains valid for outcomes mapping, prerequisites, reference values and the optional bank unless changed below.
- Date: 2026-10-19. Branch: `polish/l09-before-teaching`.
- Authorization: D5 „yes“ (2026-10-19) in [the review](2026-10-19-polish-review.md); blueprint approved by Ondřej Mottl on 2026-10-19 („Other than that, I approve“).
- Requested work: resolve E1–E5 and the cross-artifact findings A2, A3, A4 and A6 in the exercise.
- Stable task IDs: all 28 IDs (`L09-U01`–`L09-U08`, `L09-N01`–`L09-N20`) keep their numbers and purpose. Code objects used across tasks keep their names (`sst_vyska`, `data_porovnani`, `vec_cook`).

## Changes

| Finding | Change |
|---|---|
| A6 / E1 | „Jak získat a otevřít soubory“ follows L08: the two stable URLs (`/L09/current/code/cviceni.R`, `/L09/current/data/allometrie_stromu.csv`), saving steps, a note about moving files out of the Downloads folder, and the box-drawing folder tree with `L09_praktikum.Rproj`. The README/GitHub „Download raw file“ route and „Po vydání cvičení…“ are removed. „Jak se skriptem pracovat“ names the task dependencies (which core objects later tasks use), as in L08. |
| A2 | One bridging sentence after the variable list: these are different trees from the previous lesson, and height is now the response, not a predictor. |
| A3 / E2 | `vec_barvy_druhu` uses the deck palette `#4E9A8A` / `#C2613A` / `#2E6CA4`; `vec_symboly_druhu` (16 / 17 / 15) stays. The U01 expected result names colours and shapes if needed. |
| A4 | Shared five outcomes, „Po dokončení cvičení budete schopni:“. |
| E3 | The R² section and U04 introduce „celkový součet čtverců (anglicky total sum of squares, zkratka SST)“, so the object name `sst_vyska` stays but the wording matches the written materials. |
| E4 | The U03 plotting scaffold defines three logical row selectors once in supplied code (e.g. `vec_radky_monticola <- data_predikce$druh_stromu == "Pinus monticola"`), so each `lines()` call fits within 80 characters and students change only the `y =` column. Hint 2 and the expected result are adjusted accordingly. No other code line exceeds 80 characters. |
| E5 | `read.csv()` without `stringsAsFactors`/`check.names`; the explanatory comment is shortened accordingly. |

## Timing

Unchanged core budget of about 70 minutes of direct work; the U03 selector change saves about a minute of copy-editing, and the longer preparation text adds about two minutes of reading. This is still below the 85–95-minute ceiling; the optional bank (N15 for reading the arch through residual means) absorbs faster groups. No new core task is added in this round.

## Review outcomes (2026-10-19)

- Independent exercise review (Sonnet, capable general-purpose, balanced): no High or Medium findings; five Low:
  - F1: run, restart and dependency instructions incomplete.
  - F2: function calls on the `<-` line.
  - F3: unexplained `KEEP.OUT.ATTRS`/`stringsAsFactors` and a redundant `factor()` step in the `expand.grid()` code of U03, N04 and N16.
  - F4: the pointer to the data README went nowhere for students.
  - F5: U03 Nápověda 1 restated the task, plus wrapping nits and RSS not glossed.
- All five resolved:
  - the preparation run instruction now covers the palette vectors, and a sentence says to run uncommented worked examples;
  - restart means rerunning the script from the top, including examples, and the dependency list names the U04 and U05 objects;
  - vertical assignments throughout;
  - `expand.grid()` simplified, with one sentence on why the factor levels match;
  - the course-site link label „Původ dat o allometrii stromů“;
  - a new conceptual Nápověda 1 for U03;
  - RSS glossed as „součet čtverců residuí (residual sum of squares, RSS)“.
- Revalidated after the fixes:
  - clean `--vanilla` sourcing passes and all numeric expected values reproduce;
  - the U03 scaffold was solved for all three models;
  - the N04 grid factor levels match `data_stromy`;
  - the only line over 80 characters is the CSV URL.
- Timing: the reviewer estimates 80–100 minutes of direct novice work, against this blueprint's 70. The upper end touches the 85–95-minute band, and U08 can move into discussion or home study. No restructuring; a classroom timing trial is advisable.

## Validation required

Parse and UTF-8 checks; clean `--vanilla` source run from a temporary student-style folder with only `cviceni.R` and `data/allometrie_stromu.csv`; untracked reference harness solving all 28 tasks with every stated expected value checked; visual inspection of the recoloured plots; longest-line check (≤ 80 characters); prohibited-pattern and first-use audits; independent read-only review with `.ai/agents/exercise-reviewer.md` (capable general-purpose model, balanced effort); human approval.

## Pre-teaching review 2026-11-23

Source: [2026-11-23-pre-teaching-review.md](2026-11-23-pre-teaching-review.md) (findings E1–E9, decisions D1–D3 of Ondřej Mottl).

Changes:

- U07: residual histogram added to the scaffold („stejně jako v minulé lekci“), as `Zadání` step 2, and to the expected result (two humps near −5 and +3 m, range about −11 to +8 m, longer negative tail); the arch is named „nelinearita“; Cook's distance introduced as known from earlier lessons.
- U08: one student note that coefficient intervals and confidence bands are not used because the lesson compares models rather than interpreting coefficients; the hint lists nonlinearity and the independence assumption among limitations.
- Data notes: each tree is one row; the data documentation does not say how the trees were selected, so they are treated as independent observations, judged from data collection rather than from a graph.
- Terminology: „predikce“ for predictions on new grids in prose (U03, N02, N04, N16; object names `odhad_*_m` kept so later tasks still work); „referenční skupina“ in the formula refresher; „predikovat“ in the L08 bridge.
- Task anatomy: supplied code of N02, N04, N09 and N10 moved into runnable worked examples before the task headings; the commented templates of N13 and N15 moved before their headings; `Zadání` steps renumbered.
- N09 hint explains `identical()`; N16 `Zadání` shows the selector for one species.

Standing-practice dispositions (exercise): `plot_residual_histogram` applied (U07); `check_independence_from_design` applied (data notes, U08 hint); `report_standard_error` and `report_confidence_interval` omitted with the reason stated to students in U08 (N16 still shows prediction intervals); `plot_distribution_before_summary` omitted with reason: U01 draws the scatter plot of both variables before any model or summary statistic.

Timing: unchanged by decision D3 (2026-11-23); the review estimated 90–105 minutes of direct work for an absent beginner, and the histogram adds about two minutes.

Validation: clean `--vanilla` source run from a student-style folder (`cviceni.R` plus `data/allometrie_stromu.csv`) passes; the prepared objects exist and `data_stromy` is unchanged; the reference harness re-solved all tasks, and the changed tasks reproduce: N02 predictions and AIC equal with Pseudotsuga menziesii as reference, N04 differences −4,17 / −4,17 and −3,73 / −5,96 m, N09 63/62/62 rows and 62 after the correction, N10 62 and 62 rows that are not identical, N16 species maxima 73,66, 70,61 and 69,85 cm. The histogram was inspected as an image.

Independent re-check (same `exercise-reviewer.md` subagent, Sonnet at medium effort, 2026-11-23): all findings resolved or handled by decision, no new findings; all 28 tasks keep the field order; clean `--vanilla` run and fresh harness reproduce the changed tasks; ready for human review. Not verified: GUI trial, classroom timing.

## Five-model alignment 2026-11-27

Approved by Ondřej on 2026-11-27 („I approve all recommended options, start with the exercise“), after the skripta (2026-11-26) and deck (2026-11-27) moved from three to five candidate models. Plan and values: `2026-11-23-pre-teaching-review.md`, section „Exercise and Moodle alignment with the five candidate models“.

Outcome mapping (learning outcome 4 now reads „…včetně modelů s určitým prediktorem a bez něj…“):

- Outcome 1 (R² from sums of squares): U04, now with the limits R² = 0 and R² = 1 and the check that SS_total is the RSS of the null model (`deviance(mod_nulovy)`).
- Outcome 2 (highest R² is not the best model): U04 interpretation on nesting (Průměry druhů have more coefficients than Společná přímka but a lower R²), U05.
- Outcome 3 (R², adjusted R², AIC): U05, U06 with five rows.
- Outcome 4 (candidate set with and without a predictor): five ideas and the worked example before U02 (`mod_nulovy`, `mod_spolecny`), U02 (`mod_druh`, `mod_aditivni`, `mod_interakce`), the block on choosing predictors before U08 and the U08 bullet on which predictors the model needs.
- Outcome 5 (defence): U07, U08.

Changes: formula refresher with `~ 1` and `~ skupina`; data note on the overlap of the diameter ranges (about 6–70 cm); U04 hand calculation of RSS and R² for `mod_aditivni` only, the other R² from `summary()`; adjusted R² explained as „úprava za počet pozorování a koeficientů“, null model k = 1; U06 skeleton with five model names and n and k filled in; AIC prose says it is not a share of variability; extras N03 (five models, 1/2/3/4/6), N05 (model names), N07, N08 (rows selected by model name, `!=` explained), N09 (63/63/62/62/62), N14 (five), N17–N19 (five candidates); new optional N21 draws the two horizontal-line models; closing self-check question 6 on predictors. Deviation from the approved wording: the U08 block says that candidates were set in advance from the biological question but does not name `step()`, because `exercises.md` forbids mentioning an out-of-scope command only to contrast it.

Timing: estimated 95–105 minutes of direct work for an absent beginner (previously 90–105, accepted under D3). The extra model in U02, the larger U05, the predictor bullet in U08 and the new prose add about 6–8 minutes; one hand calculation in U04 and the prefilled n and k in U06 save about 4 minutes. Not trialled in class.

Validation (2026-11-27): parse and UTF-8 checks pass (no byte-order mark, no replacement characters); clean `--vanilla` source run of the unfilled script from a student-style folder passes; an untracked reference harness solves all 29 tasks (U01–U08, N01–N21) and every stated expected value holds (R² 0/0,768/0,051/0,793/0,797, adjusted R² 0/0,764/0,020/0,782/0,779, AIC differences −89,98/−93,88/+0,69/−3,20/+2,83, N08 ΔAIC 0,374, N09 63/63/62/62/62, N21 26,0 m and 29,6/25,6/23,3 m); no prohibited session, package, path or GUI pattern; one line over 80 characters, the data URL.

Independent review (`exercise-reviewer.md`, Sonnet at high effort, a full-script audit; it re-ran the script and expected values on its own scratch copy): no high findings. Fixed: nested models (vnořené modely) are now introduced in the R² prose before U04, and U04 Nápověda 1 points to them instead of stating the rule; the block before U08 explains why species alone does not lower AIC; the `all.equal()` explanation precedes its first call; U05 step 2 also asks for `r2_adj_spolecny`; N07 now uses `mod_interakce` (RSS about 1643,7, R² 0,797) instead of repeating U04; wording (the pair sentence, the N21 sentence in the U03 intro, a note on the two meanings of „průměr“, R² = 1 „na odhadnutých hodnotách modelu“, `sst_vyska` named where SS_total is defined, the AIC prose without the unexplained parameter count, the closing pointer „U02 a U04–U08“, U07 names the model with the lowest AIC). The same reviewer re-checked the fixes: all resolved, no new issues. Left for Ondřej: timing. The reviewer estimates 90–105 minutes without Příprava (100–115 with it) and suggests, if time is short, making the two extra plot copies in U03 step 3 optional; an internal checkpoint: students should start U05 by about minute 60.

After the fixes: parse passes; the harness (now also checking N07 on `mod_interakce`) passes all 44 checks; the only line over 80 characters is the data URL. `R/check_prior_practices.R L09` (2026-11-27): 55 applied, 6 missing, 8 not triggered; the six missing rows are the same as on 2026-11-23 and keep their recorded dispositions (`check_predictor_correlation` not applicable or a regex miss, `interpret_coefficient_conditionally` deck a regex miss, `report_standard_error` and `report_confidence_interval` omitted with the reason stated to students).

Human review: Ondřej approved the aligned exercise on 2026-11-27 („I confirm the exercise“), after reviewing the review page of the complete script. He chose no timing countermeasure, so U03 step 3 stays as written and the minute-60 checkpoint stays internal.
