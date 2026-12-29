# Qualia Abstraction Axioms in Lean 4: From Minimal Relational Negative Results (v0.2) to Restored Total-System Axioms (v0.3)

[![Lean 4 Kernel Verification](https://github.com/Junghoo09/qualia-abstraction-lean/actions/workflows/lean_ci.yml/badge.svg)](https://github.com/Junghoo09/qualia-abstraction-lean/actions/workflows/lean_ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

**Author:** Junghoo Huh (Independent Researcher)  
**Format:** Formal Logic, Negative-Result Contrast, & Restored Total-System Formalization (Pure Lean 4 Core / `Init` only; zero external dependencies, zero `sorryAx`)  
**Modules:** [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) (v0.2 historical contrast, 35 theorems) · [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) (v0.3 restored Total-System axioms, 26 theorems)  
**Korean Summary:** [SUMMARY_KO.md](./SUMMARY_KO.md) · **Unedited Adversarial Audits:** [v0.1 (`codex_audit_report.md`)](./codex_audit_report.md) · [v0.3 (`codex_audit_report_v3.md`)](./codex_audit_report_v3.md)

---

## 1. Version Evolution & Transparent Disclosure (Why v0.1/v0.2 Broke vs. What v0.3 Restores)

This repository is a **transparent, machine-checked formal logic note** — not a claim to have solved the hard problem of consciousness or built a consciousness detector.

### Why v0.1 / v0.2 Admitted the 2-Bit Partial Circuit, Multi-Real, and 3-Cycle Countermodels

When the author's original dialogue-derived axioms were first translated into Lean 4 in **v0.1**, the AI-assisted formalization treated `X` as an **unconstrained arbitrary point** in `Obj` and **omitted four core axioms from the author's design**:

1. **The Total-System Abstraction Axiom (`total_abstracts_parts`):** `∀ a, InX a → a ≠ X → Abs X a` — `X` is not an arbitrary element of a graph; `X` is the **Total System** (`InX` domain), from which every proper internal part `a ≠ X` is directionally abstracted.
2. **Strict `X ∪ Xᶜ` Exterior Separation (`InX`, `comp_X_exterior`, `inX_no_handle_exterior`, `exterior_no_abs_inX`):** `Comp X` lies strictly in the 100% exterior `Xᶜ` (`¬ InX`), nothing inside `X` can handle `Xᶜ`, and nothing in `Xᶜ` can directionally abstract objects inside `X`.
3. **System-Internal Completeness (`IsCompleteInX`):** Self-completeness inside `X` is tied to having zero incoming abstraction arrows within `X ∪ Xᶜ`, separating the Total System `X` from every incomplete proper part inside it.
4. **Asymmetric Removal / Ablation Dependence (`SurvivesWithout`, `abs_implies_removal_dep`):** Directional abstraction `u → a` requires asymmetric ablation dependence (`¬ SurvivesWithout a u ∧ SurvivesWithout u a`), refuting disconnected noise sources.

Because those four axioms were missing in v0.1, our cold-blooded external adversarial audit (`Player ≠ Referee`, preserved unedited in [codex_audit_report.md](./codex_audit_report.md)) legitimately destroyed v0.1 with a 2-bit partial lookup gate (`Bool × Bool`), a multi-real model, a 3-cycle with no origin, and a 2×2 `(IsQ, IsReal)` independence model.

In **v0.2**, rather than hiding those kill-shots, we formalized every one of them directly in [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) as machine-verified negative theorems. We **preserve v0.2 intact** as an explicit historical contrast showing exactly what fails when the Total-System axioms are omitted.

### What v0.3 Restores — and the Honest Open Frontier

In **v0.3** ([`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean)), we restore the complete 12/12 Total-System axiom structure (`TotalSystem`) alongside v0.2 and verify all **61 theorems (35 in v0.2 + 26 in v0.3)** in the Lean 4.16.0 kernel with **zero `sorryAx`**:

- **Unique Origin Inside `X`:** `unique_real_in_X` and `no_two_reals_in_X` prove that inside `InX`, `X` is the **unique** `IsReal` object (eliminating v0.2's `multiQSystem` and `cycle3System` inside `X`).
- **Universal Proper-Part Falsification:** `proper_part_falsified_by_S` and `proper_part_not_isReal` prove that **every proper internal part** `a ≠ X` in `InX` (logic `L`, a pizza, a CPU, a single pixel, a partial circuit) triggers `FalsifierS a` and fails `IsReal`.
- **2-Bit Partial LUT Ruled Out:** `two_bit_partial_lut_fails_total_system` proves that v0.2's 2-bit partial lookup table `Expr(a, z) := (a = (false,false)) ∧ (z = (false,true))` violates `total_abstracts_parts`.
- **System-Internal Completeness & Contrapositive Exterior Falsification:** `X_is_complete_in_X`, `proper_part_incomplete_in_X`, and `contrapositive_L_handles_comp_refutes_eq_X` (if `L` handles `Comp q`, then `q ≠ X`).
- **Ablation / Removal Test:** `ablation_survival_refutes_abs` and `proper_part_removal_dep_on_X` refute unrelated noise modules (`SurvivesWithout q u → ¬ Abs u q`).
- **Constructive Consistency (`totalToyModel`):** A 4-element finite model `{totalX, logicL, part, ext}` proves `TotalSystem` is 100% consistent (zero contradictions).
- **Honest Open Frontier (`physicalTotalModel`):** We explicitly construct an isomorphic `TotalSystem` where the unique origin `X` is relabeled as the **Physical Universe Total (`P_total`)** rather than the **Phenomenal Total (`Q`)** (`physicalTotal_also_valid`). Pure relational axioms alone cleanly eliminate all proper parts, cycles, and multi-reals, **leaving the genuine philosophical frontier intact**: distinguishing `X = Q` (Phenomenal Total) from `X = P_total` (Physical Total) requires grounding beyond pure relational structure.

---

## 2. v0.3 Restored Total-System Theorems (`QualiaAbstractionV3.lean`)

All v0.3 definitions and proofs live in [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) under `namespace QualiaAbstractionV3`.

### Restored `TotalSystem` Axioms
- **Domain split (`X ∪ Xᶜ`):** `InX : Obj → Prop` with `x_in_X : InX X`, `l_in_X : InX L`, `l_ne_X : L ≠ X`, `comp_X_exterior : ¬ InX (Comp X)`.
- **Total-system directional abstraction:** `total_abstracts_parts : ∀ a, InX a → a ≠ X → (Expr X a ∧ ¬ Expr a X)`.
- **Exterior isolation:** `inX_no_handle_exterior : ∀ a e, InX a → ¬ InX e → ¬ Handle a e` and `exterior_no_abs_inX : ∀ e a, ¬ InX e → InX a → ¬ (Expr e a ∧ ¬ Expr a e)`.
- **Self-evaluation & connection:** `val_X : val X = X`, `expr_not_comp : ∀ a b, Expr a b → b ≠ Comp a`.
- **Removal / ablation dependence:** `abs_implies_removal_dep : ∀ u a, (Expr u a ∧ ¬ Expr a u) → (¬ SurvivesWithout a u ∧ SurvivesWithout u a)`.

### Machine-Verified v0.3 Theorem Inventory (26 Theorems)

| Category | Theorem | Formal Statement / Role |
|---|---|---|
| **Core Relations** | `abs_ne`, `expr_refutes_reverse_abs`, `abs_asymm`, `falsifierS_refutes_real` | Irreflexivity, strict asymmetry, and `FalsifierS q → ¬ IsReal q` |
| **Origin & Uniqueness** | `X_isReal`, `X_no_falsifierS`, `exists_real_in_X` | Total System `X` has 0 incoming arrows and cannot be falsified by `S` |
| **Origin & Uniqueness** | `unique_real_in_X`, `no_two_reals_in_X` | `InX a → IsReal a → a = X`; eliminates multi-real & 3-cycle countermodels inside `X` |
| **Proper-Part Elimination** | `proper_part_falsified_by_S`, `proper_part_not_isReal` | Every proper part `a ≠ X` in `InX` triggers `FalsifierS a` and fails `IsReal` |
| **Logic `L` & `IsQ`** | `X_abstracts_L`, `L_not_isReal`, `L_not_isQ`, `X_isQ` | `Abs X L`, `L` fails both `IsReal` and `IsQ`, while `X` passes all 3 `IsQ` checks automatically |
| **v0.2 Countermodel Blocked** | `two_bit_partial_lut_fails_total_system` | v0.2's 2-bit partial lookup gate violates `total_abstracts_parts` |
| **Completeness & Exterior** | `X_is_complete_in_X`, `proper_part_incomplete_in_X`, `contrapositive_L_handles_comp_refutes_eq_X` | `X` is uniquely complete in `X`; if `Handle L (Comp q)`, then `q ≠ X` |
| **Ablation / Removal Test** | `ablation_survival_refutes_abs`, `proper_part_removal_dep_on_X` | `SurvivesWithout q u → ¬ Abs u q`; every proper part depends asymmetrically on `X` |
| **Consistency Model** | `totalToyModel` (`totalToy_X_isReal`, `totalToy_X_isQ`, `totalToy_part_falsified`, `totalToy_part_not_isReal`) | 4-element constructive consistency witness `{totalX, logicL, part, ext}` |
| **Honest Open Frontier** | `physicalTotalModel` (`physicalTotal_also_valid`) | Isomorphic `TotalSystem` with `X = physTotal` (`P_total`), showing `X = Q` vs. `X = P_total` is unseparated by pure relational axioms alone |

---

## 3. Historical Contrast: v0.2 Minimal System & Negative Results (`QualiaAbstraction.lean`)

Preserved **unchanged** from v0.2 as a baseline showing what happens when `TotalSystem`'s domain/abstraction axioms are omitted:

| Category | Theorem | Formal Statement / Role |
|---|---|---|
| **Positive** | `abs_ne`, `expr_refutes_reverse_abs`, `abs_asymm`, `falsifierS_refutes_real`, `real_iff_not_falsifierS` | Irreflexivity, asymmetry, and `IsReal q ↔ ¬ FalsifierS q` |
| **Positive** | `not_isQ_L`, `bottom_not_isQ`, `contrapositive_exterior_falsification`, `conditional_X_isQ`, `not_expr_reverse_insufficient_witness` | Elimination of `L` & bottom objects; classical contrapositive lemmas |
| **Consistency** | `toySystem` (`toy_q_*`, `toy_zero_*`, `toy_out_*`, `toy_refutes_theorem7_premise`) | 4-element model `{q, l, zero, out}`; `.out` refutes Theorem 7's universal premise |
| **Negative (v0.2)** | `twoBitCircuit_satisfies_all_criteria` | Stateless 2-bit partial LUT passes `IsQ ∧ IsReal ∧ ¬ FalsifierS` under minimal `System` |
| **Negative (v0.2)** | `falsifierS_does_not_refute_isQ` | `chainCircuitSystem` (`10 → 00 → 01`) satisfies `IsQ ∧ FalsifierS` |
| **Negative (v0.2)** | `independence_2x2_single_model`, `independence_2x2` | All 4 cells of `(IsQ, IsReal)` realized in a single 4-element model (`quadrantSystem`) |
| **Negative (v0.2)** | `multiQ_extensional_equiv`, `multiQ_non_unique` | Non-uniqueness even when `∀ x, IsReal x ↔ IsQ x` |
| **Negative (v0.2)** | `cycle3_no_real` | 3-cycle satisfies minimal `System` with zero `IsReal` objects |

### Relation to Prior Philosophical & Formal Context

Both the v0.2 2-bit partial circuit impossibility result and the v0.3 `X = Q` vs. `X = P_total` isomorphism frontier connect to classic structural-triviality and explanatory-gap arguments:

- **Hilary Putnam (1988), *Representation and Reality*** ("Putnam's rock" triviality argument)
- **David J. Chalmers (1996), *The Conscious Mind*** (structural/functional descriptions vs. first-person phenomenal experience)
- **Scott Aaronson (2014), *"Why I Am Not An Integrated Information Theorist (or, The Unconscious Expander)"*** (purely structural proxies admitting trivial circuits)

---

## 4. Building & Verifying Locally

Requires [elan](https://github.com/leanprover/elan) (toolchain pinned in [`lean-toolchain`](./lean-toolchain) to `leanprover/lean4:v4.16.0`):

```bash
lake build
lake env lean AuditAxioms.lean
```

### Verified `#print axioms` Output (Lean 4.16.0 Kernel CI)

Verified by `Lean (version 4.16.0, x86_64-unknown-linux-gnu, commit 128a1e6b0a82, Release)` in GitHub Actions (`lake build` + `lake env lean AuditAxioms.lean`):

```text
'QualiaAbstraction.abs_ne' does not depend on any axioms
'QualiaAbstraction.expr_refutes_reverse_abs' does not depend on any axioms
'QualiaAbstraction.abs_asymm' does not depend on any axioms
'QualiaAbstraction.falsifierS_refutes_real' does not depend on any axioms
'QualiaAbstraction.real_iff_not_falsifierS' does not depend on any axioms
'QualiaAbstraction.not_isQ_L' does not depend on any axioms
'QualiaAbstraction.bottom_not_isQ' does not depend on any axioms
'QualiaAbstraction.contrapositive_exterior_falsification' depends on axioms: [propext, Classical.choice, Quot.sound]
'QualiaAbstraction.conditional_X_isQ' depends on axioms: [propext, Classical.choice, Quot.sound]
'QualiaAbstraction.not_expr_reverse_insufficient_witness' does not depend on any axioms
'QualiaAbstraction.toy_q_isQ' depends on axioms: [propext]
'QualiaAbstraction.toy_q_isReal' depends on axioms: [propext]
'QualiaAbstraction.toy_q_no_falsifier' depends on axioms: [propext]
'QualiaAbstraction.toy_zero_passes_1_and_2' depends on axioms: [propext]
'QualiaAbstraction.toy_zero_not_isQ' depends on axioms: [propext]
'QualiaAbstraction.toy_zero_not_isReal' depends on axioms: [propext]
'QualiaAbstraction.toy_out_unrelated' depends on axioms: [propext]
'QualiaAbstraction.toy_out_isReal' depends on axioms: [propext]
'QualiaAbstraction.toy_out_not_isQ' depends on axioms: [propext]
'QualiaAbstraction.toy_refutes_theorem7_premise' depends on axioms: [propext]
'QualiaAbstraction.twoBitComp_ne' depends on axioms: [propext]
'QualiaAbstraction.twoBitComp_involutive' does not depend on any axioms
'QualiaAbstraction.twoBitCircuit_isQ' depends on axioms: [propext]
'QualiaAbstraction.twoBitCircuit_isReal' depends on axioms: [propext]
'QualiaAbstraction.twoBitCircuit_no_falsifier' depends on axioms: [propext]
'QualiaAbstraction.twoBitCircuit_satisfies_all_criteria' depends on axioms: [propext]
'QualiaAbstraction.chain_b_isQ' depends on axioms: [propext]
'QualiaAbstraction.chain_b_falsifierS' depends on axioms: [propext]
'QualiaAbstraction.chain_b_not_isReal' depends on axioms: [propext]
'QualiaAbstraction.falsifierS_does_not_refute_isQ' depends on axioms: [propext]
'QualiaAbstraction.independence_2x2_single_model' depends on axioms: [propext]
'QualiaAbstraction.independence_2x2' depends on axioms: [propext]
'QualiaAbstraction.multiQ_extensional_equiv' depends on axioms: [propext]
'QualiaAbstraction.multiQ_non_unique' depends on axioms: [propext]
'QualiaAbstraction.cycle3_no_real' depends on axioms: [propext]
'QualiaAbstractionV3.abs_ne' does not depend on any axioms
'QualiaAbstractionV3.expr_refutes_reverse_abs' does not depend on any axioms
'QualiaAbstractionV3.abs_asymm' does not depend on any axioms
'QualiaAbstractionV3.falsifierS_refutes_real' does not depend on any axioms
'QualiaAbstractionV3.X_isReal' depends on axioms: [propext, Classical.choice, Quot.sound]
'QualiaAbstractionV3.X_no_falsifierS' depends on axioms: [propext, Classical.choice, Quot.sound]
'QualiaAbstractionV3.proper_part_falsified_by_S' does not depend on any axioms
'QualiaAbstractionV3.proper_part_not_isReal' does not depend on any axioms
'QualiaAbstractionV3.unique_real_in_X' depends on axioms: [propext, Classical.choice, Quot.sound]
'QualiaAbstractionV3.no_two_reals_in_X' depends on axioms: [propext, Classical.choice, Quot.sound]
'QualiaAbstractionV3.exists_real_in_X' depends on axioms: [propext, Classical.choice, Quot.sound]
'QualiaAbstractionV3.X_abstracts_L' does not depend on any axioms
'QualiaAbstractionV3.L_not_isReal' does not depend on any axioms
'QualiaAbstractionV3.L_not_isQ' does not depend on any axioms
'QualiaAbstractionV3.X_isQ' does not depend on any axioms
'QualiaAbstractionV3.two_bit_partial_lut_fails_total_system' does not depend on any axioms
'QualiaAbstractionV3.X_is_complete_in_X' depends on axioms: [propext, Classical.choice, Quot.sound]
'QualiaAbstractionV3.proper_part_incomplete_in_X' does not depend on any axioms
'QualiaAbstractionV3.contrapositive_L_handles_comp_refutes_eq_X' does not depend on any axioms
'QualiaAbstractionV3.ablation_survival_refutes_abs' does not depend on any axioms
'QualiaAbstractionV3.proper_part_removal_dep_on_X' does not depend on any axioms
'QualiaAbstractionV3.totalToy_X_isReal' depends on axioms: [propext, Classical.choice, Quot.sound]
'QualiaAbstractionV3.totalToy_X_isQ' depends on axioms: [propext]
'QualiaAbstractionV3.totalToy_part_falsified' depends on axioms: [propext]
'QualiaAbstractionV3.totalToy_part_not_isReal' depends on axioms: [propext]
'QualiaAbstractionV3.physicalTotal_also_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
PASS: Zero sorryAx detected across all theorems.
```

- **Zero `sorryAx`** across all **61 verified theorems** (35 in `QualiaAbstraction` v0.2 + 26 in `QualiaAbstractionV3` v0.3).
- Classical choice (`Classical.choice`) appears only where case splitting (`by_cases`) over general `InX` / `Obj` equality is used (`X_isReal`, `unique_real_in_X`, etc.); every structural elimination lemma (`proper_part_falsified_by_S`, `X_isQ`, `two_bit_partial_lut_fails_total_system`, `contrapositive_L_handles_comp_refutes_eq_X`, `ablation_survival_refutes_abs`, `proper_part_removal_dep_on_X`) depends on **zero axioms**.

---

## 5. 한국어 요약 (Concise Korean Overview)

- **v0.2 ([`QualiaAbstraction.lean`](./QualiaAbstraction.lean), 보존됨):** 최소 관계 공리계(`System`)에서는 2비트 부분 조회표, 2×2 독립성, 복수 실재, 3-사이클 반례가 성립함을 Lean 4로 직접 증명한 역사적 대조군.
- **v0.3 ([`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean), 신규 복원):** v0.1/v0.2 AI 형식화 과정에서 누락되었던 저자의 핵심 **전체계(Total System) 공리**(`∀ a, InX a → a ≠ X → Abs X a`), `X ∪ Xᶜ` 외부 분리, 계 내부 완전성(`IsCompleteInX`), 제거/절제 의존성(`SurvivesWithout`)을 복원하여 `X` 내부 유일 근원성(`unique_real_in_X`), 모든 진부분의 반증(`proper_part_falsified_by_S`), 2비트 부분 LUT 배제(`two_bit_partial_lut_fails_total_system`), 무모순성(`totalToyModel`)을 Lean 4 커널로 증명함. 동시에 순수 관계 공리만으로는 `X = Q` vs `X = P_total`이 구조적으로 동형임(`physicalTotalModel`)을 정직한 미해결 경계선으로 명시함.

자세한 한국어 설명은 [SUMMARY_KO.md](./SUMMARY_KO.md)를 참고하십시오.

---

## 6. AI Assistance & Audit Disclosure

- **Conceptual design & research direction:** Junghoo Huh (Independent Researcher).
- **AI-assisted formalization:** AI coding assistants translated the axioms and countermodels into Lean 4 syntax, maintained Lake/CI configuration, and executed axiom audits. All mathematical claims are verified directly by the Lean 4.16.0 kernel (`lake build` + `#print axioms`).
- **External adversarial audits (`Player ≠ Referee`):**
  - v0.1 unedited audit report: [codex_audit_report.md](./codex_audit_report.md)
  - v0.3 unedited re-audit report: [codex_audit_report_v3.md](./codex_audit_report_v3.md) — confirms v0.3 genuinely achieves internal `IsReal` existence/uniqueness and global `IsReal ∧ IsQ` uniqueness, while exposing new v0.3 kill-shots: (1) v0.2's partial LUT survives if `InX = {00, 01}`, (2) a **complete 2-bit star circuit** `Expr(a,z) = ¬a₁ ∧ ¬a₀ ∧ (z₁ ⊕ z₀)` satisfies all `TotalSystem` axioms, (3) `total_abstracts_parts` acts as a star-root fiat, (4) exterior `IsReal` leak & a 4-object `TotalSystem` (`X → B → L, X → L, E`) restoring global 2×2 `(IsQ, IsReal)` independence plus an internal `L → B → C → L` 3-cycle, (5) trivial auto-extension `SurvivesWithout a u := ¬ Expr u a`, and (6) the frontier admits not only `X = Q` vs. `X = P_total` but arbitrary finite star-rooted circuits.
