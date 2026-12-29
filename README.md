# Qualia Abstraction Axioms in Lean 4: From Minimal Negative Results (v0.2) to Cantor-Boolean Mereological Systems, Operational Ablation, and Epistemic Independence (v0.5)

[![Lean 4 Kernel Verification](https://github.com/Junghoo09/qualia-abstraction-lean/actions/workflows/lean_ci.yml/badge.svg)](https://github.com/Junghoo09/qualia-abstraction-lean/actions/workflows/lean_ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

**Author:** Junghoo Huh (Independent Researcher)  
**Format:** Formal Logic, Negative-Result Contrast, & Progressive Axiomatic Hardening (Pure Lean 4.16.0 Core / `Init` only; zero external dependencies, zero `sorryAx`)  
**Modules (224 verified public theorems total):**
- [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) — **v0.2** (preserved untouched: minimal relational system + formalized v0.1 negative results, **35 public theorems**, 0 private)
- [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) — **v0.3** (preserved untouched: restored Total-System axioms, **26 public theorems**, 0 private)
- [`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean) — **v0.4** (preserved untouched: infinite embedding, strict acyclicity, ablation, isomorphism invariance, symmetry breaking, **67 public theorems**, 8 private)
- [`QualiaAbstractionV5.lean`](./QualiaAbstractionV5.lean) — **v0.5** (Cantor-Boolean mereological system with derived top origin `derivedX`, operational state-subtraction `remove`, internal arithmetic subalgebra, non-degenerate reflective `val`, Cantor uncountability, and 4-Theorem Goal 2 verdict, **96 public theorems**, **0 private theorems**)

**Korean Summary:** [SUMMARY_KO.md](./SUMMARY_KO.md)  
**Unedited External Adversarial Audits (`Player ≠ Referee`):** [v0.1 (`codex_audit_report.md`)](./codex_audit_report.md) · [v0.3 (`codex_audit_report_v3.md`)](./codex_audit_report_v3.md) · [v0.4 (`codex_audit_report_v4.md`)](./codex_audit_report_v4.md) · [v0.5 (`codex_audit_report_v5.md`)](./codex_audit_report_v5.md)

---

## 1. Transparent Version Progression (v0.2 → v0.3 → v0.4 → v0.5)

This repository is a **transparent, machine-checked formal logic project** — not a claim to have solved the hard problem of consciousness or built a third-person consciousness detector. Every prior module (`v0.2`, `v0.3`, `v0.4`) and every unedited external adversarial audit (`codex_audit_report*.md`) is preserved intact so readers can verify exactly which countermodels each axiom kills and which structural limits remain.

| Milestone | Module | Public Theorems (`sorryAx = 0`) | What Was Achieved | What External Adversarial Audit Exposed |
|---|---|---:|---|---|
| **v0.2** | [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) | 35 | Formalized minimal relational axioms and machine-verified v0.1's kill-shots as negative theorems | 2-bit partial LUT, 2×2 `(IsQ, IsReal)` independence, multi-real non-uniqueness, 3-cycle with no origin |
| **v0.3** | [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) | 26 | Restored `InX` / `Xᶜ` domain split, `total_abstracts_parts`, completeness, and ablation; internal `IsReal` uniqueness | Partial LUT via `InX = {00, 01}`, complete 2-bit star gate (`Bool × Bool`), internal `L → B → C → L` 3-cycle, exterior `.ext` `IsReal` leak, `SurvivesWithout a u := ¬ Expr u a` auto-extension |
| **v0.4** | [`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean) | 67 | Pigeonhole impossibility killing all finite types (`Fin n`, `Bool × Bool`, `Fin k → Bool`), universal finite acyclicity (`AbsPath`), `no_self_survival` + `dep_trans`, domain-scoped `IsRealInX`, `SystemIso`, and non-circular `PlainRelAuto` | Countable static graphs, ordinal `ω+2`, constant `val := fun _ => X`, modified ablation auto-extension `a ≠ u ∧ ¬ Abs u a`, cardinality-only `code`, Star-Root fiat, overdetermined `all_inX` integer example, `X = P_total` survival |
| **v0.5** | [`QualiaAbstractionV5.lean`](./QualiaAbstractionV5.lean) | 96 (0 private) | **Goal 1:** Eliminated primitive `X` field (`derivedX := join L (rem L)`), derived `L ≠ derivedX` and `total_abstracts_parts_derived` via Cantor diagonalization, replaced primitive `SurvivesWithout` with operational `remove` (refuting all linear orders including `ω+2` and refuting all 3 trivial relational formulas on `SurvivesIntact`), added internal arithmetic `(num, addOp, mulOp)`, non-constant/non-identity contractive `val`, `IsTotalQ ↔ derivedX`, and uncountable Boolean consistency (`v5BooleanModel`). **Goal 2:** 4-Theorem verdict covering uncountable `SystemIsoV5` barrier, non-overdetermined `Option Int` symmetry breaking, Cantor uncountability (`no_countable_model_of_v5`), and exact epistemic independence pair (`functionalIllusionLayer` vs. `phenomenalGroundedLayer`). | `Expr`/`Abs` reduce to strict reverse `PartOf`; bounded top element still forced by `join_rem_covers` (`T = rem bot`); `SurvivesPartial` coincides on `InX` with `a ≠ u ∧ ¬ Abs u a`; arithmetic ops attachable classically via `Classical.choose` without internal syntax/provability; indicator `val` still passes; uncountable static Boolean families `FinCofin(ℕ) × P(S)` survive; third-person axioms do not entail `Immediate` (see Section 5 & [`codex_audit_report_v5.md`](./codex_audit_report_v5.md)) |

---

## 2. v0.5 Formal Achievements (`QualiaAbstractionV5.lean`, 96 Public Theorems, 0 Private)

All v0.5 definitions and proofs live in [`QualiaAbstractionV5.lean`](./QualiaAbstractionV5.lean) under `namespace QualiaAbstractionV5`. Every theorem in v0.5 is public and registered 1-to-1 in [`AuditAxioms.lean`](./AuditAxioms.lean).

### Goal 1 — Cantor-Boolean Mereology, Operational Ablation, Internal Arithmetic, & Uncountable Consistency

1. **Derived Origin `derivedX` (No Primitive `X : Obj` Field):**
   - `CantorBooleanTotalSystem` omits `X : Obj`, `L ≠ X`, and `total_abstracts_parts` from its structure fields.
   - `derivedX := join L (rem L)` is a derived `def`, proved independent of the choice of `L` (`join_rem_eq_derivedX : ∀ a, InX a → join a (rem a) = derivedX`).
   - `L_ne_derivedX_thm` is **proved as a theorem** from Cantor diagonalization (`cantor_no_surj_nat_to_inX`) + `L_countable_expr` + `proper_part_abstracted`.
   - `total_abstracts_parts_derived`, `abs_trans_derived`, `no_abs_cycle_v5`, `exists_unique_origin_derived`, `isCompleteInX_iff_derivedX` (distinct syntactic definition from `IsRealInX`), and `isTotalQ_iff_derivedX` are all proved as theorems.
2. **Operational State-Subtraction Ablation (`remove : Obj → Obj → Obj`) & Linear-Order Impossibility:**
   - Replaces primitive `SurvivesWithout` with an internal subtraction operator `remove a u` (`remove_inX`, `remove_le`, `remove_disjoint`, `remove_covers`).
   - Derives two distinct survival predicates:
     - `SurvivesPartial a u := InX a ∧ InX u ∧ remove a u ≠ bot` (`no_self_survival_partial`, `abs_implies_removal_dep_partial`, `dep_monotone_partOf_partial`).
     - `SurvivesIntact a u := InX a ∧ InX u ∧ a ≠ bot ∧ remove a u = a` (`no_self_survival_intact`, `abs_destroys_intact`, `overlap_destroys_intact`).
   - Unconditionally refutes all three Expr/Abs-only auto-extensions against `SurvivesIntact`: `trivial_not_expr_fails_v5`, `trivial_neq_not_expr_fails_v5`, and `trivial_neq_not_abs_fails_v5`.
   - **Linear-Order Impossibility (`no_linear_order_admits_remove` & `no_linear_order_admits_ablation`):** Proves (even in a standalone structure-free lattice theorem without Cantor cardinality) that NO linearly ordered bounded lattice with `bot < L < top` can admit ANY `remove` operator — unconditionally eliminating Codex v0.4 Countermodel D (ordinal $\omega + 2$) and every linear chain.
3. **Internal Arithmetic Subalgebra & Non-Degenerate Reflective `val`:**
   - Embeds `(num, addOp, mulOp)` inside `L` (`add_hom`, `mul_hom`, `L_abstracts_num`, `L_infinite_expr_derived`, `addOp_comm_on_num`, `mulOp_comm_on_num`).
   - Constrains `val` to be monotone, contractive, non-constant, and non-identity on `InX`, proving both `const_val_fails_v5` and `id_val_fails_v5` (plus `val_bot_eq_bot`).
4. **Cantor Diagonalization & Elimination of All Finite and Countable Models:**
   - `cantor_no_surj_nat_to_inX` and `cantor_diagonal_unexpressible_in_L` prove genuine diagonal incompleteness of countable `L` inside uncountable `InX`.
   - `no_countable_model_of_v5` proves NO `CantorBooleanTotalSystem` embeds injectively into `Nat`, eliminating `Nat` (`no_nat_model_of_v5`), `Option Nat` (`no_option_nat_model_of_v5`), `List Bool` (`no_list_bool_model_of_v5` — killing finite binary strings, standard Turing machine configurations, and PA syntax graphs), all `Fin n` (`no_finite_model_of_v5`), `Bool × Bool` (`no_2bit_circuit_model_of_v5`), and all `Fin k → Bool` (`no_kbit_circuit_model_of_v5`).
5. **Constructive Uncountable Consistency (`v5BooleanModel`) & Honest Local `IsQ` Witness:**
   - Constructs the uncountable Boolean algebra `FinCofinEven × PowersetOdd` (`V5Set`, `v5BooleanModel`) proving relative consistency of every v0.5 axiom.
   - Explicitly witnesses `intermediate_part_can_be_local_isQ` on `bridgeSet`, confirming that local `IsQ` still admits proper-part fixed points that fail `IsTotalQ` and `IsRealInX`.

### Goal 2 — The 4-Theorem Verdict (`Q` vs. `P_total`, Zero Fiat Smuggling)

1. **Theorem A — Uncountable Structural Isomorphism Barrier (`SystemIsoV5`):**
   - `v5_iso_preserves_all` proves `InX`, `IsRealInX`, `FalsifierS`, `IsQ`, `IsTotalQ`, and `IsCompleteInX` (plus `SurvivesPartial`, `SurvivesIntact`) are invariant under `SystemIsoV5`.
   - Connects distinct nominal uncountable models `phenomenalV5Model` (`Q`) and `physicalV5Model` (`P_total`) via `phenomenalPhysicalV5Iso`, proving `v5_phenomenal_physical_iso_indistinguishable` and `v5_non_iso_separation_necessary`.
2. **Theorem B — Non-Overdetermined Symmetry Breaking (`PlainRelAutoV5` & `Option Int`):**
   - `plain_auto_v5_fixes_X` and `v5_not_homogeneous_inX` prove non-circularly that every unlabeled `(InX, Expr)` automorphism fixes `derivedX`.
   - `option_int_homogeneous_refuted_purely_by_symmetry` fixes v0.4's `all_inX` clash with `comp_X_exterior` by using `Option Int` with explicit exterior `none` (`optInt_has_exterior_and_comp_exterior`) and translation automorphisms (`optInt_homogeneous_inX`).
3. **Theorem C — Cantor Uncountability (`no_countable_model_of_v5`):**
   - Eliminates every finite, countable, and Turing-enumerable physical substrate, while honestly leaving uncountable physical models (`physicalV5Model`) intact.
4. **Theorem D — Exact Logical Isolation of First-Person Grounding (`EpistemicLayer` Independence Pair):**
   - Separates `EpistemicLayer` (`Seems`, `Immediate`) cleanly from `CantorBooleanTotalSystem` (zero phenomenal predicates smuggled into the base structure).
   - Proves conditional positive theorems `anti_illusionist_grounding_refutes_zombie` and `anti_illusionist_grounding_forces_immediate_X`.
   - Constructs TWO epistemic layers over the **exact same** uncountable `v5BooleanModel` with identical `Seems`:
     - `functionalIllusionLayer` (`functional_illusion_v5_consistent`): `Seems` active, `ZombieIllusionism`, `¬ AntiIllusionistGrounding`.
     - `phenomenalGroundedLayer` (`phenomenal_grounded_v5_consistent`): `AntiIllusionistGrounding`, `¬ ZombieIllusionism`, `Immediate derivedX`.
   - `anti_illusionist_grounding_independent_of_v5` proves inside Lean 4 that `AntiIllusionistGrounding` is **strictly logically independent** of the pure third-person structural axioms (`CantorBooleanTotalSystem`).

---

## 3. Historical Contrast Modules (Preserved Untouched)

- **v0.4 ([`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean), 67 public theorems):** Preserved untouched as the snapshot audited in [`codex_audit_report_v4.md`](./codex_audit_report_v4.md).
- **v0.3 ([`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean), 26 public theorems):** Preserved untouched as the snapshot audited in [`codex_audit_report_v3.md`](./codex_audit_report_v3.md).
- **v0.2 ([`QualiaAbstraction.lean`](./QualiaAbstraction.lean), 35 public theorems):** Preserved untouched as the minimal baseline and formalized negative-result suite from [`codex_audit_report.md`](./codex_audit_report.md).

---

## 4. Building & Verifying Locally

Requires [elan](https://github.com/leanprover/elan) (pinned in [`lean-toolchain`](./lean-toolchain) to `leanprover/lean4:v4.16.0`):

```bash
lake build
lake env lean AuditAxioms.lean
```

### Verified `#print axioms` Summary (Lean 4.16.0 Kernel CI — [Run `52558947002`](https://github.com/Junghoo09/qualia-abstraction-lean/actions/runs/52558947002))

Verified on `Lean (version 4.16.0, x86_64-unknown-linux-gnu, commit 128a1e6b0a82, Release)` at commit `05f0b776e539b10e896262e31e606e1c02913033`:

- **224 / 224 public theorems audited across all four modules** (`35` in v0.2 + `26` in v0.3 + `67` in v0.4 + `96` in v0.5; `0` private theorems in v0.5).
- **Zero `sorryAx`**, zero user-defined `axiom`s, zero external dependencies (`Init` only).
- Axiom breakdown across the 96 v0.5 public theorems (verified directly from CI logs): 37 depend on zero axioms, 10 on `[propext]`, 12 on `[propext, Quot.sound]`, and 37 on `[propext, Classical.choice, Quot.sound]` (including `noncomputable def v5BooleanModel` and classical diagonalization).

---

## 5. External Adversarial Audit Verdict — v0.5 (`codex_audit_report_v5.md`)

An unedited external adversarial audit (`Player ≠ Referee`) of `QualiaAbstractionV5.lean` at commit `05f0b776e539b10e896262e31e606e1c02913033` (CI Run `52558947002`) is preserved verbatim in [`codex_audit_report_v5.md`](./codex_audit_report_v5.md).

### What Passed (🟢 Pass)
- **Lean 4.16.0 kernel verification & 100% public coverage:** All 224 public theorems (96 in v0.5, 0 private in v0.5) match `AuditAxioms.lean` with 0 omissions and 0 `sorryAx`.
- **Elimination of all v0.4 finite and countable countermodels:** `no_countable_model_of_v5` and `cantor_diagonal_unexpressible_in_L` eliminate `infiniteTotalModel`, static countable star graphs, `Nat`, `Option Nat`, `List Bool`, standard halting Turing configurations, and finite PA syntax graphs.
- **Elimination of all linear orders (`ω+2`):** `no_linear_order_admits_remove` and `no_linear_order_admits_ablation` rule out every bounded linear chain with `bot < L < top`.
- **Elimination of primitive `X` field, constant `val`, and identity `val`:** `derivedX` is derived without an `X` field, `L ≠ derivedX` is derived via Cantor diagonalization, and both `const_val_fails_v5` and `id_val_fails_v5` hold.
- **Goal 2 formal theorems:** Uncountable `SystemIsoV5` barrier (`v5_non_iso_separation_necessary`), non-circular `PlainRelAutoV5` fixed-point theorem (`plain_auto_v5_fixes_X`), removal of v0.4's `all_inX` clash via `Option Int`, and the same-model epistemic independence pair (`anti_illusionist_grounding_independent_of_v5`, clearing Codex v0.4 Task F) are all formally verified.

### What Caveats & Kill-Shots Remain (🟡 Caveat / 🔴 Kill-Shot)
- **Order-theoretic reduction & Top-Element Fiat (K1, K2):** On `InX`, `Expr a b ↔ Abs a b ↔ b < a` (`PartOf b a ∧ b ≠ a`), and `join_rem_covers` forces a global maximum `T = rem bot` directly in the lattice axioms rather than emerging from dynamics.
- **Ablation split & lack of dynamics (K3):** While `SurvivesIntact` refutes all 3 Expr/Abs-only formulas and `remove` kills linear orders, `SurvivesPartial` on `InX` is still equivalent to `a ≠ u ∧ ¬ Abs u a`, and `remove` is automatically satisfied by set difference `s \ t` on static Boolean algebras without temporal/causal dynamics.
- **Classical arithmetic attachment & indicator `val` (K4, K5):** `(addOp, mulOp)` satisfies natural-number homomorphisms on `num` without internal syntax/provability/Gödel numbering, and a top-indicator map (`T ↦ T`, else `bot`) still satisfies the non-constant/non-identity/monotone/contractive `val` axioms.
- **Boundary-forced `IsTotalQ` & surviving local `IsQ` fixed points (K6, K7):** `IsTotalQ a ↔ a = T` is already determined on `InX` by `¬ InX (Comp a)` alone (`comp_X_exterior` + `proper_part_comp_inX`), while local `IsQ` still admits infinitely many proper-part fixed points (`bridgeSet` and tail sets).
- **`Option Int` still fails for multiple independent reasons (K8):** Removing `all_inX` fixes v0.4's vacuous exterior clash and the proof proceeds purely via symmetry, though `Option Int` also fails countability, linearity, and lack of endpoints.
- **Epistemic layer nuances (K9, K10, K11):** `AntiIllusionistGrounding` does not link specific `Seems p` content to `Immediate w`, permits exterior `Immediate` objects (uniqueness is restricted to `InX`), and by Theorem D's own independence result ($\Gamma_{V5} \not\models \mathrm{Immediate}(T)$ and $\Gamma_{V5} \not\models \neg \mathrm{Immediate}(T)$), third-person structural axioms alone cannot decide phenomenal immediacy.
- **Uncountable non-phenomenal countermodels survive (K12):** Static uncountable Boolean algebras of the form $\mathrm{FinCofin}(\mathbb{N}) \times \mathcal{P}(S)$ for any infinite $S \supseteq \mathbb{N}$ (including `v5BooleanModel` itself and $\mathrm{FinCofin}(\mathbb{N}) \times \mathcal{P}(\mathbb{R})$, plus infinite descending `Abs` chains) satisfy every v0.5 axiom. *(Codex also notes that pure $\mathcal{P}(\mathbb{R})$ or $\mathcal{P}(\mathbb{N})$ under inclusion fails `L_countable_expr`, validating the product construction.)*
- **Overall Codex v0.5 Verdict:** 🟢 **Pass** as a machine-checked formal theory of uncountable mereological lattices with operational subtraction, arithmetic subalgebra, contractive reflection, isomorphism barriers, and epistemic extension independence; 🟡 **Caveat** on structural hardening interpretations; 🔴 **Kill-Shot** as an independent third-person identification theory of phenomenal consciousness (a limit confirmed directly by v0.5's own Theorem D).

---

## 6. AI Assistance & Authorship Disclosure

- **Conceptual design & research direction:** Junghoo Huh (Independent Researcher).
- **AI-assisted formalization & auditing:** AI coding tools assisted with Lean 4 formalization, CI configuration, and independent external adversarial audits (`codex_audit_report*.md`). All mathematical proofs are machine-checked directly by the Lean 4.16.0 kernel (`lake build` + `#print axioms`).
