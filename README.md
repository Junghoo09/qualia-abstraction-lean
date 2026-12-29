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
**Unedited External Adversarial Audits (`Player ≠ Referee`):** [v0.1 (`codex_audit_report.md`)](./codex_audit_report.md) · [v0.3 (`codex_audit_report_v3.md`)](./codex_audit_report_v3.md) · [v0.4 (`codex_audit_report_v4.md`)](./codex_audit_report_v4.md) · [v0.5 code (`codex_audit_report_v5.md`)](./codex_audit_report_v5.md) · [v0.5 docs & claims (`codex_final_doc_audit_v5.md`)](./codex_final_doc_audit_v5.md)

---

## 1. Transparent Version Progression (v0.2 → v0.3 → v0.4 → v0.5)

This repository is a **transparent, machine-checked formal logic project** — not a claim to have solved the hard problem of consciousness or built a third-person consciousness detector. Every prior module (`v0.2`, `v0.3`, `v0.4`) and every unedited external adversarial audit (`codex_audit_report*.md`) is preserved intact so readers can verify exactly which countermodels each axiom kills and which structural limits remain.

| Milestone | Module | Public Theorems (`sorryAx = 0`) | What Was Achieved | What External Adversarial Audit Exposed |
|---|---|---:|---|---|
| **v0.2** | [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) | 35 | Formalized minimal relational axioms and machine-verified v0.1's kill-shots as negative theorems | 2-bit partial LUT, 2×2 `(IsQ, IsReal)` independence, multi-real non-uniqueness, 3-cycle with no origin |
| **v0.3** | [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) | 26 | Restored `InX` / `Xᶜ` domain split, `total_abstracts_parts`, completeness, and ablation; internal `IsReal` uniqueness | Partial LUT via `InX = {00, 01}`, complete 2-bit star gate (`Bool × Bool`), internal `L → B → C → L` 3-cycle, exterior `.ext` `IsReal` leak, `SurvivesWithout a u := ¬ Expr u a` auto-extension |
| **v0.4** | [`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean) | 67 | Pigeonhole impossibility killing all finite types (`Fin n`, `Bool × Bool`, `Fin k → Bool`), universal finite acyclicity (`AbsPath`), `no_self_survival` + `dep_trans`, domain-scoped `IsRealInX`, `SystemIso`, and non-circular `PlainRelAuto` | Countable static graphs, ordinal `ω+2`, constant `val := fun _ => X`, modified ablation auto-extension `a ≠ u ∧ ¬ Abs u a`, cardinality-only `code`, Star-Root fiat, overdetermined `all_inX` integer example, `X = P_total` survival |
| **v0.5** | [`QualiaAbstractionV5.lean`](./QualiaAbstractionV5.lean) | 96 (0 private) | **Goal 1:** Eliminated primitive `X` field (`derivedX := join L (rem L)`), derived `L ≠ derivedX` via Cantor diagonalization and `total_abstracts_parts_derived` via lattice maximality + `proper_part_abstracted`, replaced primitive `SurvivesWithout` with operational `remove` (refuting bounded linear lattices with `bot < L < top`, including `ω+2`, and refuting 3 trivial relational formulas on `SurvivesIntact` under `overlap_witness`), added internal arithmetic `(num, addOp, mulOp)`, non-constant/non-identity contractive `val`, `IsTotalQ ↔ derivedX`, and an explicit classical uncountable model (`v5BooleanModel`). **Goal 2:** 4-Theorem verdict covering uncountable `SystemIsoV5` barrier, symmetry-based `Option Int` refutation (removing v0.4's `all_inX` conflict), uncountable-domain requirement (`no_countable_model_of_v5`, given `embedSeq`), and same-model epistemic extension independence (`functionalIllusionLayer` vs. `phenomenalGroundedLayer`). | Uncountability is assumed upfront via `embedSeq : (Nat → Bool) ↪ InX` (Cardinality Fiat); `Expr`/`Abs` reduce to strict reverse `PartOf`; bounded top element still forced by `join_rem_covers` (`T = rem bot`); `SurvivesPartial` coincides on `InX` with `a ≠ u ∧ ¬ Abs u a`; arithmetic ops attachable classically to any `Nat` injection without internal syntax/provability; indicator `val` passes; `AntiIllusionistGrounding` reduces to `(∃ p, Seems p) ∧ Immediate T ∧ (∀ w ∈ InX, Immediate w → w = T)` (K9); opposing epistemic layers work on any v0.5 model (K11), and a third extension (`¬ G ∧ ¬ Z`) also exists; uncountable static Boolean families `FinCofin(ℕ) × P(S)` survive (see Section 5 & [`codex_audit_report_v5.md`](./codex_audit_report_v5.md), [`codex_final_doc_audit_v5.md`](./codex_final_doc_audit_v5.md)) |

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
   - Under `overlap_witness`, refutes all three Expr/Abs-only auto-extensions against `SurvivesIntact`: `trivial_not_expr_fails_v5`, `trivial_neq_not_expr_fails_v5`, and `trivial_neq_not_abs_fails_v5`.
   - **Linear-Order Impossibility (`no_linear_order_admits_remove` & `no_linear_order_admits_ablation`):** Proves (in a standalone lattice theorem without Cantor cardinality) that NO linearly ordered bounded lattice with `bot < L < top` can admit a subtraction operator satisfying the `remove` laws — eliminating Codex v0.4 Countermodel D (ordinal $\omega + 2$) and proving no `CantorBooleanTotalSystem` can be linearly ordered on `InX`.
3. **Internal Arithmetic Subalgebra & Non-Degenerate Reflective `val`:**
   - Embeds `(num, addOp, mulOp)` inside `L` (`add_hom`, `mul_hom`, `L_abstracts_num`, `L_infinite_expr_derived`, `addOp_comm_on_num`, `mulOp_comm_on_num`).
   - Constrains `val` to be monotone, contractive, non-constant, and non-identity on `InX`, proving both `const_val_fails_v5` and `id_val_fails_v5` (plus `val_bot_eq_bot`).
4. **Cantor Diagonalization & Elimination of Countable Object Domains (Given `embedSeq`):**
   - Given the cardinality assumption `embedSeq : (Nat → Bool) ↪ InX` and countable `enumL : Nat → Obj` covering `Expr L`, `cantor_no_surj_nat_to_inX` proves no `Nat → Obj` surjects onto `InX` (note: while `cantor_diagonal_unexpressible_in_L` uses diagonalization in its proof, its bare statement `∃ w, InX w ∧ ¬ Expr L w` is also witnessed trivially by `w := L`; the non-trivial strength sits in `cantor_no_surj_nat_to_inX` and `L_ne_derivedX_thm`).
   - `no_countable_model_of_v5` proves NO `CantorBooleanTotalSystem` embeds injectively into `Nat`, eliminating models whose full object domain is `Nat` (`no_nat_model_of_v5`), `Option Nat` (`no_option_nat_model_of_v5`), `List Bool` (`no_list_bool_model_of_v5` — which mathematically rules out any model whose entire object domain is a countable encoding such as finite binary strings, standard Turing machine configurations, or PA syntax graphs, without directly formalizing Turing machines or PA in Lean), all `Fin n` (`no_finite_model_of_v5`), `Bool × Bool` (`no_2bit_circuit_model_of_v5`), and all `Fin k → Bool` (`no_kbit_circuit_model_of_v5`).
5. **Explicit Classical Uncountable Model (`v5BooleanModel`) & Honest Local `IsQ` Witness:**
   - Defines `noncomputable def v5BooleanModel` over the uncountable Boolean algebra `FinCofinEven × PowersetOdd` (`V5Set`), establishing relative consistency of every v0.5 axiom using standard Lean classical axioms (`propext`, `Classical.choice`, `Quot.sound`).
   - Explicitly witnesses `intermediate_part_can_be_local_isQ` on `bridgeSet`, confirming that local `IsQ` still admits proper-part fixed points that fail `IsTotalQ` and `IsRealInX`.

### Goal 2 — The 4-Theorem Verdict (`Q` vs. `P_total`, Zero Phenomenal Predicate Smuggling in Base Structure)

1. **Theorem A — Uncountable Structural Isomorphism Barrier (`SystemIsoV5`):**
   - `v5_iso_preserves_all` proves `InX`, `IsRealInX`, `FalsifierS`, `IsQ`, `IsTotalQ`, and `IsCompleteInX` are invariant under `SystemIsoV5` (and separate theorems `v5_iso_preserves_survives_partial` and `v5_iso_preserves_survives_intact` prove invariance of `SurvivesPartial` and `SurvivesIntact`).
   - Connects two distinct nominal wrapper types over the same `v5BooleanModel` — `phenomenalV5Model` (`PhenomV5Obj`) and `physicalV5Model` (`PhysV5Obj`) — via `phenomenalPhysicalV5Iso`, proving `v5_phenomenal_physical_iso_indistinguishable` and `v5_non_iso_separation_necessary` (demonstrating that isomorphism-invariant relational predicates cannot distinguish differently labeled copies of the same structure, NOT claiming to model physical spacetime/dynamics).
2. **Theorem B — Symmetry-Based Refutation with the `all_inX` Conflict Removed (`PlainRelAutoV5` & `Option Int`):**
   - `plain_auto_v5_fixes_X` and `v5_not_homogeneous_inX` prove non-circularly that every unlabeled `(InX, Expr)` automorphism fixes `derivedX`.
   - `option_int_homogeneous_refuted_purely_by_symmetry` removes v0.4's vacuous `all_inX` clash with `comp_X_exterior` by using `Option Int` with explicit exterior `none` (`optInt_has_exterior_and_comp_exterior`) and translation automorphisms (`optInt_homogeneous_inX`), deriving a contradiction purely via symmetry (though `Option Int` also fails countability, linearity, and endpoint axioms independently; see K8).
3. **Theorem C — Uncountable Domain Requirement (`no_countable_model_of_v5`):**
   - Eliminates every v0.5 model whose object domain embeds injectively into `Nat` (including finite and countable state-space domains), while leaving uncountable static models (`v5BooleanModel`, nominal wrapper `physicalV5Model`, and general `FinCofin(ℕ) × P(S)`) intact. This is a formal property of v0.5's axioms (driven by `embedSeq`), not a proof that real-world finite or computable physical systems cannot be conscious.
4. **Theorem D — Model-Theoretic Extension Independence of `EpistemicLayer` Over `v5BooleanModel`:**
   - Separates `EpistemicLayer` (`Seems`, `Immediate`) cleanly from `CantorBooleanTotalSystem` (no phenomenal predicates in the base structure, and no constraints on `Seems`/`Immediate` in the base structure).
   - Proves conditional positive theorems `anti_illusionist_grounding_refutes_zombie` (`G → ¬ Z`) and `anti_illusionist_grounding_forces_immediate_X`.
   - Constructs TWO epistemic layers over the **exact same** `v5BooleanModel` with identical `Seems`:
     - `functionalIllusionLayer` (`functional_illusion_v5_consistent`): `Seems` active, `ZombieIllusionism`, `¬ AntiIllusionistGrounding`.
     - `phenomenalGroundedLayer` (`phenomenal_grounded_v5_consistent`): `AntiIllusionistGrounding`, `¬ ZombieIllusionism`, `Immediate derivedX`.
   - `anti_illusionist_grounding_independent_of_v5` establishes model-theoretic extension independence of `AntiIllusionistGrounding` over the fixed base model `v5BooleanModel` (note: `¬ G → Z` does NOT hold — a third extension `Immediate a ↔ a = L` satisfies `¬ G ∧ ¬ Z`, so `G` and `Z` do not exhaust all extensions).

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
- Axiom breakdown across the 96 v0.5 public theorems (verified directly from CI logs): 37 depend on zero axioms, 10 on `[propext]`, 12 on `[propext, Quot.sound]`, and 37 on `[propext, Classical.choice, Quot.sound]` (theorems using classical diagonalization or depending on `noncomputable def v5BooleanModel`).

---

## 5. External Adversarial Audit Verdicts — v0.5 (`codex_audit_report_v5.md` & `codex_final_doc_audit_v5.md`)

Two unedited external adversarial audits (`Player ≠ Referee`) are preserved verbatim:
- **v0.5 Code Audit ([`codex_audit_report_v5.md`](./codex_audit_report_v5.md)):** Audited `QualiaAbstractionV5.lean` at commit `05f0b776e539b10e896262e31e606e1c02913033` (CI Run `52558947002`).
- **v0.5 Documentation & Claims Audit ([`codex_final_doc_audit_v5.md`](./codex_final_doc_audit_v5.md)):** Audited commit `278f54b` (`README.md`, `SUMMARY_KO.md`, CI Run `52561925475`, and plain-language summary claims); every line-level correction flagged there has been applied directly to this document.

### What Passed (🟢 Pass)
- **Lean 4.16.0 kernel verification & 100% public coverage:** All 224 public theorems (96 in v0.5, 0 private in v0.5; 232 total declarations including 8 private helpers in v0.4) match `AuditAxioms.lean` with 0 omissions and 0 `sorryAx`.
- **Elimination of finite and countable object domains (given `embedSeq`):** `no_countable_model_of_v5` and `cantor_no_surj_nat_to_inX` eliminate `infiniteTotalModel`, static countable star graphs, `Nat`, `Option Nat`, `List Bool`, and any model whose full object domain is countable.
- **Elimination of bounded linear orders (`ω+2`):** `no_linear_order_admits_remove` and `no_linear_order_admits_ablation` rule out every bounded linear lattice with `bot < L < top` independently of uncountability.
- **Elimination of primitive `X` field, constant `val`, and identity `val`:** `derivedX` is derived without an `X` field, `L ≠ derivedX` is derived via Cantor diagonalization, and both `const_val_fails_v5` and `id_val_fails_v5` hold.
- **Goal 2 formal theorems:** Uncountable `SystemIsoV5` barrier (`v5_non_iso_separation_necessary`), non-circular `PlainRelAutoV5` fixed-point theorem (`plain_auto_v5_fixes_X`), removal of v0.4's `all_inX` clash via `Option Int`, and the same-model epistemic extension independence pair (`anti_illusionist_grounding_independent_of_v5`) are all formally verified.

### What Caveats & Kill-Shots Remain (🟡 Caveat / 🔴 Kill-Shot)
- **Cardinality Fiat:** Uncountability (`2^ℕ ↪ InX`) is required upfront as a structure field (`embedSeq_inj`) rather than emerging from `Abs`, `val`, `remove`, or arithmetic.
- **Order-theoretic reduction & Top-Element Fiat (K1, K2):** On `InX`, `Expr a b ↔ Abs a b ↔ b < a` (`PartOf b a ∧ b ≠ a`), and `join_rem_covers` forces a global maximum `T = rem bot` directly in the lattice axioms rather than emerging from dynamics.
- **Ablation split & lack of dynamics (K3):** While `SurvivesIntact` refutes all 3 Expr/Abs-only formulas (under `overlap_witness`) and `remove` kills bounded linear orders, `SurvivesPartial` on `InX` is still equivalent to `a ≠ u ∧ ¬ Abs u a`, and `remove` is automatically satisfied by set difference `s \ t` on static Boolean algebras without temporal/causal dynamics.
- **Classical arithmetic attachment & indicator `val` (K4, K5):** `(addOp, mulOp)` can be attached classically via `Classical.choose` to *any* injective `Nat` embedding without internal syntax/provability/Gödel numbering, and a top-indicator map (`T ↦ T`, else `bot`) still satisfies the non-constant/non-identity/monotone/contractive `val` axioms.
- **Boundary-forced `IsTotalQ` & surviving local `IsQ` fixed points (K6, K7):** `IsTotalQ a ↔ a = T` is already determined on `InX` by `¬ InX (Comp a)` alone (so `Comp` can be replaced by any top-only exterior marker), while local `IsQ` still admits infinitely many proper-part fixed points (`bridgeSet` and tail sets).
- **`Option Int` still fails for multiple independent reasons (K8):** Removing `all_inX` fixes v0.4's vacuous exterior clash and the proof proceeds purely via symmetry, though `Option Int` also fails countability, linearity, and lack of endpoints.
- **Epistemic layer equivalence, exterior leak, and universal extension independence (K9, K10, K11):**
  - **K9 exact reduction:** Over `CantorBooleanTotalSystem`, `AntiIllusionistGrounding` is logically equivalent to `(∃ p, Seems p) ∧ Immediate T ∧ (∀ w ∈ InX, Immediate w → w = T)`, does not link specific `Seems p` content to `Immediate w`, and permits a third extension (`Immediate a ↔ a = L`) satisfying `¬ G ∧ ¬ Z`.
  - **K10:** Exterior `Immediate` objects are not ruled out (uniqueness is restricted to `InX`).
  - **K11:** Because `EpistemicLayer` adds unconstrained predicates `Seems` and `Immediate`, opposing epistemic layers can be attached to *any* v0.5 base model (not only `v5BooleanModel`), confirming that third-person structural axioms alone cannot decide `Immediate(T)`.
- **Uncountable non-phenomenal countermodels survive (K12):** Static uncountable Boolean algebras of the form $\mathrm{FinCofin}(\mathbb{N}) \times \mathcal{P}(S)$ for any infinite $S \supseteq \mathbb{N}$ (including `v5BooleanModel` itself and $\mathrm{FinCofin}(\mathbb{N}) \times \mathcal{P}(\mathbb{R})$, plus infinite descending `Abs` chains) satisfy every v0.5 axiom. *(Codex also notes that pure $\mathcal{P}(\mathbb{R})$ or $\mathcal{P}(\mathbb{N})$ under inclusion fails `L_countable_expr`, validating the product construction.)*
- **Overall Codex Verdict:** 🟢 **Pass** as a machine-checked formal mathematics project (224/224 public theorems, `0 sorryAx`); 🟡 **Caveat** on structural hardening interpretations; 🔴 **Kill-Shot** as an independent third-person identification theory of phenomenal consciousness or a proof narrowing real-world consciousness to two candidates.

---

## 6. AI Assistance & Authorship Disclosure

- **Conceptual design & research direction:** Junghoo Huh (Independent Researcher).
- **AI-assisted formalization & auditing:** AI coding tools assisted with Lean 4 formalization, CI configuration, and independent external adversarial audits (`codex_audit_report*.md`). All mathematical proofs are machine-checked directly by the Lean 4.16.0 kernel (`lake build` + `#print axioms`).
