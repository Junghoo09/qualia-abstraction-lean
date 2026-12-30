# Qualia Abstraction Axioms in Lean 4

[![Lean 4 Kernel Verification](https://github.com/Junghoo09/qualia-abstraction-lean/actions/workflows/lean_ci.yml/badge.svg)](https://github.com/Junghoo09/qualia-abstraction-lean/actions/workflows/lean_ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

Junghoo Huh (Independent Researcher) leads this project. **Yeobaek (여백), OpenAI Codex (AI), wrote the v0.7.0 code, research note and documentation updates** following a research discussion with Junghoo09.

[한국어 연구 노트](./ABSTRACTION_REALIZATION_KO.md) · [Build and verify](#4-build-and-verify) · [Earlier results in Korean](./SUMMARY_KO.md)

## v0.7.0 · What can you guarantee with incomplete information?

Two lamps start in either `10` or `01`. The first digit represents the left lamp and `1` means lit. You know that exactly one lamp is lit. You may toggle one switch once.

| Initial state | Toggle the left switch | Final number lit | Switch needed to turn both off |
|---|---|---:|---|
| `10` | `00` | 0 | Left |
| `01` | `11` | 2 | Right |

**You can guarantee that the lamps match.** Toggling the left switch works in both cases, even though the starting pair and the final count are each impossible to predict exactly from the initial count alone. To guarantee that both lamps go dark, the initial count plus the left lamp's value suffices.

### Three modules

1. [Actions and predictions](./QualiaAbstractionV7.lean) · A deterministic policy sees only a reading `α(s)` of a state `s`. It guarantees a goal exactly when each possible reading admits an action that succeeds for **every** state producing it (`achievable_iff_common_action`). A fact is predictable exactly when its value is constant across each such group (`predictable_iff_constant`). Full recovery is possible if and only if distinct states always give distinct readings (`recoverable_iff_injective`).
2. [Evidence](./QualiaEvidenceV7.lean) · A particular record settles a question if at least one world supports the record and all supporting worlds agree on the answer. Here all four initial lamp pairs are possible. Neither the left value nor the equality flag alone determines the right value. Reading both from the same pair does (`paired_sufficient`). Appending a deterministic summary of a retained record settles exactly the same questions as before (`derived_record_iff`).
3. [From records to a predictor](./QualiaBridgeV7.lean) · A single exact predictor exists if and only if every attainable reading settles the question (`predictable_iff_all_seen_settle`). Restricting the theorem to attainable readings avoids demanding answers for impossible records.

### Scope

These results assume a specified state space, accurate observations and a fixed success condition. An existence proof can leave open how to compute the action. The lamp examples give explicit actions or counterexamples.

The v0.7.0 modules are independent of the earlier assumptions about the candidate `Q` and its proposed falsifier `S`. In the new policy model, `S` denotes the state type. In `unseen_label_underdetermined`, we deliberately allow either value of a hidden bit over the same world. No record that ignores the bit can determine it. Whether subjective experience could vary in that way remains open.

## Earlier modules through v0.6.1

The first five modules contain 292 public theorems and eight private helpers in v0.4.

- [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) — **v0.2** (preserved untouched: minimal relational system + formalized v0.1 negative results, **35 public theorems**, 0 private)
- [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) — **v0.3** (preserved untouched: restored Total-System axioms, **26 public theorems**, 0 private)
- [`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean) — **v0.4** (preserved untouched: infinite embedding, strict acyclicity, ablation, isomorphism invariance, symmetry breaking, **67 public theorems**, 8 private)
- [`QualiaAbstractionV5.lean`](./QualiaAbstractionV5.lean) — **v0.5** (preserved untouched: Cantor-Boolean mereological system with derived top origin `derivedX`, operational `remove`, internal arithmetic, contractive `val`, `embedSeq` uncountability, and 4-Theorem Goal 2 verdict, **96 public theorems**, 0 private)
- [`QualiaAbstractionV6.lean`](./QualiaAbstractionV6.lean) — **v0.6.1** (minimal `VerifiableSystem` removing v0.5's `embedSeq` and forced exterior `Comp X`, generalized cardinality-free Lawvere/Breuer–Wolpert diagonal barrier, premise-transparent `MechanicalContext` dilemma with explicit escape models, `FalsifierS` + non-implication models for `CoOff`, and structural `PhysicalismTrilemma`, **68 public theorems**, **0 private theorems**)

**Unedited External Adversarial Audits (`Player ≠ Referee`):** [v0.1 (`codex_audit_report.md`)](./codex_audit_report.md) · [v0.3 (`codex_audit_report_v3.md`)](./codex_audit_report_v3.md) · [v0.4 (`codex_audit_report_v4.md`)](./codex_audit_report_v4.md) · [v0.5 code (`codex_audit_report_v5.md`)](./codex_audit_report_v5.md) · [v0.5 docs (`codex_final_doc_audit_v5.md`)](./codex_final_doc_audit_v5.md) · [v0.6.1 code (`codex_audit_report_v6.md`)](./codex_audit_report_v6.md)

> **Explicit Epistemic Boundary (Read First):**
> **`v0.6.1` does NOT prove that `Q` is subjective consciousness (qualia), because subjective consciousness itself is unknown and undefined inside the formal system.** Inside `QualiaAbstractionV6.lean`, `Q` is strictly an unknown candidate object of `sys.Obj`. The machine-checked theorems establish only conditional structural constraints, diagonal impossibility over total query spaces, model-theoretic non-implications, and formal refutation paths for `Q` inside `VerifiableSystem` — **not** the ontological identification `Q = subjective consciousness`, **not** the existence of phenomenal qualia, and **not** a refutation of real-world physicalism.

---

## 1. History from v0.2 to v0.7.0

Version 0.7.0 asks what an observation lets us infer or achieve. The table below records the earlier approach to abstraction, the counterexamples it encountered and the assumptions that changed. The original modules and audit reports remain available for comparison.

| Milestone | Module | Public Theorems (`sorryAx = 0`) | What Was Achieved | What External Adversarial Audit Exposed |
|---|---|---:|---|---|
| **v0.2** | [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) | 35 (0 private) | Formalized minimal relational axioms and machine-verified v0.1's kill-shots as negative theorems | 2-bit partial LUT, 2×2 `(IsQ, IsReal)` independence, multi-real non-uniqueness, 3-cycle with no origin |
| **v0.3** | [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) | 26 (0 private) | Restored `InX` / `Xᶜ` domain split, `total_abstracts_parts`, completeness, and ablation; internal `IsReal` uniqueness | Partial LUT via `InX = {00, 01}`, complete 2-bit star gate (`Bool × Bool`), internal 3-cycle, exterior `.ext` `IsReal` leak, `¬ Expr u a` auto-extension |
| **v0.4** | [`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean) | 67 (8 private) | Pigeonhole impossibility killing all finite types (`Fin n`, `Bool × Bool`, `Fin k → Bool`), universal finite acyclicity (`AbsPath`), `no_self_survival` + `dep_trans`, domain-scoped `IsRealInX`, `SystemIso`, non-circular `PlainRelAuto` | Countable static graphs, ordinal `ω+2`, constant `val`, modified ablation auto-extension `a ≠ u ∧ ¬ Abs u a`, Star-Root fiat, overdetermined `all_inX` integer example, `X = P_total` survival |
| **v0.5** | [`QualiaAbstractionV5.lean`](./QualiaAbstractionV5.lean) | 96 (0 private) | Derived top origin `derivedX` (no `X` field), operational `remove` (eliminating bounded linear lattices including `ω+2`), internal arithmetic `(num, addOp, mulOp)`, non-constant/non-identity contractive `val`, `embedSeq`-driven uncountability (`no_countable_model_of_v5`), classical uncountable model `v5BooleanModel`, and 4-Theorem Goal 2 verdict (`SystemIsoV5`, `Option Int`, `EpistemicLayer` independence) | Uncountability assumed upfront via `embedSeq` (Cardinality Fiat); forced exterior `Comp X`; `Expr`/`Abs` reduce to strict reverse `PartOf`; `T = rem bot` top-element fiat; unconstrained `EpistemicLayer` predicates; static uncountable Boolean countermodels `FinCofin(ℕ) × P(S)` survive ([`codex_audit_report_v5.md`](./codex_audit_report_v5.md)) |
| **v0.6.1** | [`QualiaAbstractionV6.lean`](./QualiaAbstractionV6.lean) | 68 (0 private) | Removed both `embedSeq` (Cardinality Fiat) and forced exterior `Comp X`; proved model-theoretic independence of `∃ e, Exterior s e` (`exterior_existence_independent`) and `HasCompleteX` (`hasCompleteX_independent_of_verifiable_system`); proved generalized Lawvere/Breuer–Wolpert diagonal impossibility over arbitrary types (`Fin n`, `Nat`, `Nat → Bool`) with surjective `proj : State → DeviceCode` and fixed-point-free `flip : Out → Out`; formalized conditional `MechanicalContext` incompatibility plus two explicit escape models (`¬ HasCompleteX` and rejecting `HasCompleteX → CanVerifyTotalX`); formalized `S_TriggeredBy` refutation, two non-implication models for `CoOff` + `ConditionA`, and the 3-branch structural `PhysicalismTrilemma` (6 zero-axiom theorems) | Detached predicates reappear (`CanVerifyTotalX`, `MechanicalOnly`, `CoOff`) with `mech_bound ↔ ¬ (MechanicalOnly ∧ CanVerifyTotalX)` (K8–K11); `LRequiresCompleteX ↔ HasCompleteX` identically (K12); `VerifiableSystem` admits trivial 2-element posets and `Handle := False` (K2–K5); diagonal barrier covers all total functions `State → Out`, not restricted/approximate/probabilistic queries (K6–K7); `ConditionB` alone (or `ConditionA` on distinct internal elements) already refutes `IsCompleteTotalOrigin`, and `¬ FalsifierS` does not imply completeness (K14–K15, K18, K20); `CoOff` is unconstrained and compatible with `S` (K16–K19); Section 5 branches do not exhaust physicalism—a `Nat` model satisfies all master-theorem premises while keeping `MechanicalOnly` and refuting `Q` (K22–K31; see Section 5 & [`codex_audit_report_v6.md`](./codex_audit_report_v6.md)) |

---

## 2. v0.6.1 Formal Scope (`QualiaAbstractionV6.lean`, 68 Public Theorems, 0 Private)

All v0.6.1 definitions and proofs live in [`QualiaAbstractionV6.lean`](./QualiaAbstractionV6.lean) under `namespace QualiaAbstractionV6`. Every single v0.6.1 theorem is public and registered 1-to-1 in [`AuditAxioms.lean`](./AuditAxioms.lean).

### Section 1 — `VerifiableSystem` & Model-Theoretic Independence of Exterior Existence
- Defines `VerifiableSystem` **without** v0.5's uncountable embedding `embedSeq` and **without** a forced exterior object `Comp X`.
- `Exterior sys e := ¬ sys.InX e` is a pure derived negation; `Abs sys a b := sys.Expr a b ∧ ¬ sys.Expr b a`; `IsCompleteTotalOrigin sys x` requires `x ∈ InX`, strict abstraction over all other elements of `InX`, and no strict abstractor `u`.
- Proves `complete_origin_unique`, `L_cannot_be_complete_origin` (from the primitive non-expression field `L_not_complete_inX`, **not** a re-derivation of Gödel's incompleteness theorem), `complete_origin_triggers_S_on_parts`, universal finite acyclicity of `Abs` via `AbsPathV6` (`no_abs_cycle_v6`; note that mutual `Expr` pairs are not ruled out, only `Abs` cycles), and **`exterior_existence_independent`**: `VerifiableSystem` + `HasCompleteX` has both a finite model with no exterior (`emptyExteriorModel` over `Bool`) and a finite model with an exterior (`nonEmptyExteriorModel` over `Option Bool`). *(This is model-theoretic independence from the axioms of `VerifiableSystem`, not algorithmic or Gödelian undecidability.)*

### Section 2 — Generalized Diagonal Self-Verification Impossibility
- Proves **`lawvere_no_total_self_verification`** (0 axioms): for any types `State`, `DeviceCode`, `Out`, any surjective realization map `proj : State → DeviceCode`, and any fixed-point-free endomorphism `flip : Out → Out`, no evaluator `V : State → DeviceCode → Out` can represent every total function `Q : State → Out`.
- Specializes to Boolean queries (`no_surjective_mechanical_verifier`, `breuer_wolpert_no_total_self_verification`), `Prop`-valued queries (`no_complete_internal_prop_verifier`, `no_complete_internal_query_verifier`), and concrete type families: finite (`finite_physical_universe_cannot_self_verify` on `Fin n`), countable (`countable_universe_cannot_self_verify` on `Nat`), and uncountable (`uncountable_universe_cannot_self_verify` on `Nat → Bool`).
- **Scope limit:** The theorem is cardinality-free over `State` (given surjective `proj`), and applies to *exact representation of the entire function space* `State → Out` (or `State → Prop`). It does **not** rule out verification over restricted/observable query subsets, partial verification, approximate verification, or probabilistic verification.

### Section 3 — Conditional `MechanicalContext` Incompatibility & Explicit Escape Models
- Defines `MechanicalContext sys` with explicit `Prop` fields `CanVerifyTotalX`, `MechanicalOnly`, and `mech_bound : MechanicalOnly → CanVerifyTotalX → MechanicallyVerifiesAll V`. Importantly, `HasCompleteX sys → ctx.CanVerifyTotalX` is **not** baked into the structure — it is passed explicitly as a theorem premise.
- Proves `mechanical_only_refutes_total_self_verification`, `excluding_nonmechanical_breaks_complete_X`, `complete_X_with_self_verification_refutes_mechanical_only`, and `dawn_synthesis_three_way_incompatibility`: `HasCompleteX sys`, `HasCompleteX sys → ctx.CanVerifyTotalX`, and `ctx.MechanicalOnly` cannot hold simultaneously.
- Explicitly witnesses **both** escape hatches and the non-mechanical branch:
  - `physicalist_escape_model_consistent`: over `noCompleteXPhysicalistModel` (`Nat` with `Expr a b := b < a`), `¬ HasCompleteX`, `MechanicalOnly`, and `HasCompleteX → CanVerifyTotalX` hold together.
  - `completeX_without_self_verification_consistent`: over `emptyExteriorModel`, `HasCompleteX` and `MechanicalOnly` hold together by rejecting `HasCompleteX → CanVerifyTotalX`.
  - `nonmechanical_completeX_model_consistent`: over `emptyExteriorModel`, `HasCompleteX`, `HasCompleteX → CanVerifyTotalX`, and `¬ MechanicalOnly` hold together.
- Proves `hasCompleteX_independent_of_verifiable_system`. *(Important audit finding K12: because `sys.L_inX` is already a field of `VerifiableSystem`, `LRequiresCompleteX sys := sys.InX sys.L → HasCompleteX sys` is logically equivalent to `HasCompleteX sys` rather than a weaker independent principle.)*

### Section 4 — `FalsifierS`, Non-Implication Models for `CoOff`, & Formal Two-Sided Witnessing
- Defines `ConditionA sys u Q := ¬ sys.Expr Q u`, `ConditionB sys u Q := sys.Expr u Q`, and `S_TriggeredBy sys u Q := ConditionB sys u Q ∧ ConditionA sys u Q` (definitionally `Abs sys u Q`).
- Proves `falsifierS_refutes_Q_as_complete_X` (`S_TriggeredBy sys u Q → ¬ IsCompleteTotalOrigin sys Q`) and `exterior_cannot_trigger_S`.
- Constructs `BrainQualiaContext` with a binary relation `CoOff` and two concrete models (`anesthesiaExteriorBrainCtx` over `nonEmptyExteriorModel`, and `anesthesiaInternalBrainCtx` over `anesthesiaInternalModel`), proving **`anesthesia_correlation_does_not_trigger_S`**: in these models, `CoOff brainU Q ∧ ConditionA` holds while `¬ ConditionB` and `¬ S_TriggeredBy` hold. *(Note: this proves existential non-implication for an unconstrained predicate `CoOff` inside `VerifiableSystem` — it does NOT formalize causal anesthesia interventions, does NOT rule out models where `CoOff ∧ S_TriggeredBy` both hold, and in `anesthesiaInternalModel` the candidate `Q` already fails `IsCompleteTotalOrigin` even without `S`; see K14–K20.)*
- Proves **`Q_is_genuinely_falsifiable_by_S`**: among candidates satisfying `InX Q ∧ Abs Q L`, `emptyExteriorModel` witnesses `IsCompleteTotalOrigin ∧ ¬ FalsifierS`, while `qualiaRefutedBySModel` (`topX → candQ → logicL`) witnesses `S_TriggeredBy .topX .candQ ∧ ¬ IsCompleteTotalOrigin .candQ`. *(Again, `Q` here is an uninterpreted object in a formal poset, NOT a formalization of subjective qualia.)*

### Section 5 — Structural `PhysicalismTrilemma` (6 Zero-Axiom Theorems)
- Defines `IsToolOfL sys u := u = sys.L ∨ Abs sys sys.L u` and proves, using zero extra axioms:
  1. `trilemma_branch1_strong_physicalism_refuted`: under `hReq : HasCompleteX sys → ctx.CanVerifyTotalX`, `¬ (HasCompleteX sys ∧ ctx.MechanicalOnly)`.
  2. `trilemma_branch2_exterior_cannot_trigger_S`: any `e` with `Exterior sys e` cannot be handled from `InX` and cannot satisfy `S_TriggeredBy sys e Q` (directly from `no_handle_exterior` and `expr_inX`).
  3. `trilemma_branch3_tool_of_L_cannot_trigger_S`: given `Abs sys Q sys.L`, no `u` with `IsToolOfL sys u` can satisfy `S_TriggeredBy sys u Q` (directly from `abs_trans` and irreflexivity/asymmetry of `Abs`).
  4. `physicalism_trilemma_necessary_path`, `physicalism_trilemma_master`, and the non-vacuity witness `qualiaRefuted_topX_satisfies_necessary_path`.
- **Explicit Scope Limit:** These theorems do **not** refute physicalism in reality and do **not** exhaust all physicalist positions. As demonstrated in [`codex_audit_report_v6.md`](./codex_audit_report_v6.md) (K22–K30), even inside `VerifiableSystem` a `Nat`-chain model satisfies all premises of `physicalism_trilemma_master` while maintaining `MechanicalOnly` (`¬ HasCompleteX`) and refuting candidate `Q` via a non-`L`-tool internal witness `u`.

---

## 3. Historical Contrast Modules (Preserved Untouched)

- **v0.5 ([`QualiaAbstractionV5.lean`](./QualiaAbstractionV5.lean), 96 public theorems, 0 private):** Preserved untouched as audited in [`codex_audit_report_v5.md`](./codex_audit_report_v5.md).
- **v0.4 ([`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean), 67 public theorems, 8 private):** Preserved untouched as audited in [`codex_audit_report_v4.md`](./codex_audit_report_v4.md).
- **v0.3 ([`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean), 26 public theorems, 0 private):** Preserved untouched as audited in [`codex_audit_report_v3.md`](./codex_audit_report_v3.md).
- **v0.2 ([`QualiaAbstraction.lean`](./QualiaAbstraction.lean), 35 public theorems, 0 private):** Preserved untouched as audited in [`codex_audit_report.md`](./codex_audit_report.md).

---

## 4. Build and verify

Run these commands from the repository root. [elan](https://github.com/leanprover/elan) reads the pinned Lean 4.16.0 version from [`lean-toolchain`](./lean-toolchain). Only Lean core and the modules in this repository are needed.

```bash
lake build
lake env lean AuditAxioms.lean
```

### v0.7.0 local verification

Lean 4.16.0 checked all eight modules locally. [`AuditAxioms.lean`](./AuditAxioms.lean) reports dependencies for **314 public theorems**, including the previous 292. None depends on `sorryAx`.

| New module | Public theorems | No axiom dependencies | `Classical.choice` only |
|---|---:|---:|---:|
| `QualiaAbstractionV7` | 13 | 10 | 3 |
| `QualiaEvidenceV7` | 8 | 8 | 0 |
| `QualiaBridgeV7` | 1 | 0 | 1 |
| **Total added** | **22** | **18** | **4** |

The four dependencies come from selecting one successful action for each attainable reading in the general existence proof. The concrete lamp proofs require no such selection principle. The build also reports an unused variable in the preserved v0.6.1 source at [line 985](./QualiaAbstractionV6.lean#L985).

### Historical v0.6.1 audit · [CI run 52627465356](https://github.com/Junghoo09/qualia-abstraction-lean/actions/runs/52627465356)

Verified on `Lean (version 4.16.0, x86_64-unknown-linux-gnu, commit 128a1e6b0a82, Release)` at commit `f3561443f90e9d2b32757baea72990be0ffe215e` (Job [`162857132385`](https://github.com/Junghoo09/qualia-abstraction-lean/actions/runs/52627465356/job/162857132385)):

- **292 / 292 public theorems audited across all five modules** (`35` in v0.2 + `26` in v0.3 + `67` in v0.4 + `96` in v0.5 + `68` in v0.6.1; `0` private theorems in v0.2/v0.3/v0.5/v0.6.1, `8` private helper theorems in v0.4).
- **Zero `sorryAx`**, zero user-defined `axiom`s, zero external dependencies (`Init` only).
- **Exact axiom breakdown across the 68 v0.6.1 public theorems** (verified directly from CI logs):
  - **64** theorems depend on **zero** axioms (`does not depend on any axioms`), including all of Sections 2, 3, 4, and 5.
  - **3** theorems depend only on `[propext]`.
  - **1** theorem (`complete_origin_unique`) depends on `[propext, Classical.choice, Quot.sound]`.

---

## 5. External Adversarial Audit Verdict — v0.6.1 ([`codex_audit_report_v6.md`](./codex_audit_report_v6.md), Unedited)

An independent external adversarial audit (`Player ≠ Referee`) inspected `QualiaAbstractionV6.lean`, `AuditAxioms.lean`, `lakefile.toml`, `.github/workflows/lean_ci.yml`, commit `f3561443f90e9d2b32757baea72990be0ffe215e`, and CI Run `52627465356` directly, preserved verbatim in [`codex_audit_report_v6.md`](./codex_audit_report_v6.md).

### What Passed (🟢 Pass)
- **Kernel verification & 100% public coverage:** All 292 public theorems (68 in v0.6.1, 0 private in v0.6.1; 8 private remain in v0.4) match `AuditAxioms.lean` 1-to-1 with 0 omissions, 0 duplicates, 0 `sorryAx`, and 0 user-defined `axiom`s on Lean 4.16.0 CI Run `52627465356`.
- **Two major v0.5 structural fiats removed:** Eliminated both `embedSeq` (v0.5 Cardinality Fiat) and forced exterior `Comp X` (proving `exterior_existence_independent` and `hasCompleteX_independent_of_verifiable_system`).
- **Generalized diagonal impossibility (`lawvere_no_total_self_verification` & corollaries):** Mathematically sound, axiom-free, and valid uniformly across finite, countable, and uncountable `State` types.
- **Conditional incompatibility, explicit escape models, and zero-axiom Section 5 theorems:** All Section 3–5 theorems and non-vacuity witnesses (`physicalistEscapeContext`, `completeNoSelfVerifyContext`, `qualiaRefuted_topX_satisfies_necessary_path`) are formally sound.

### Caveats & Kill-Shots Identified (🟡 Caveat / 🔴 Kill-Shot, K1–K31)
- **Weak base structure & model degeneracy (K1–K5):** `VerifiableSystem` admits trivial 2-element rooted posets and `Handle := False`, allows mutual `Expr` pairs (only `Abs` is acyclic), and assumes `L_not_complete_inX` as a primitive existential rather than deriving Gödelian incompleteness. `exterior_existence_independent` is model-theoretic independence, not algorithmic/Gödelian undecidability.
- **Diagonal barrier vs. practical/physical verification (K6–K7):** Section 2 rules out exact realization of the *entire* function space `State → Out` (or `State → Prop`), not verification over restricted/observable query classes or partial/approximate/probabilistic verification.
- **Detached predicates in `MechanicalContext` & `LRequiresCompleteX` collapse (K8–K13):** `CanVerifyTotalX` and `MechanicalOnly` are unconstrained `Prop` fields whose constraint `mech_bound` is equivalent to `¬ (MechanicalOnly ∧ CanVerifyTotalX)`; `sys` is unused inside `MechanicalContext`; the philosophical dilemma depends entirely on the external bridge premise `hReq : HasCompleteX sys → ctx.CanVerifyTotalX`; `LRequiresCompleteX` is logically equivalent to `HasCompleteX` (since `sys.L_inX` is already a field); and `¬ MechanicalOnly` does not entail phenomenal consciousness.
- **Asymmetry of Conditions A & B, unconstrained `CoOff`, and `¬ FalsifierS` non-sufficiency (K14–K21):** `ConditionB` alone — and for distinct internal elements, `ConditionA` alone — already refutes `IsCompleteTotalOrigin`; `CoOff` is unconstrained by `VerifiableSystem` (and models with `CoOff ∧ S_TriggeredBy` also exist); `anesthesiaExteriorBrainCtx` fails `S` automatically via `expr_inX`; in `anesthesiaInternalModel`, `Q` already fails `IsCompleteTotalOrigin` even though `¬ FalsifierS` holds (maximal vs. greatest element).
- **Non-exhaustiveness of Section 5 & decisive `Nat` countermodel (K22–K31):** `IsToolOfL` does not formally capture all physical theories; Branch 3 depends on presupposing `Abs Q L`; Section 5's three branches are not an exhaustive trilemma over all physicalist positions; a `Nat`-chain model satisfies all premises of `physicalism_trilemma_master` while preserving `MechanicalOnly` and refuting `Q` via an internal non-`L`-tool `u`; and no formal invariant separates a phenomenal interpretation of `Q` from a physical interpretation.
- **Overall Codex v0.6.1 Verdict:** 🟢 **Pass** for formal soundness & diagonal impossibility theorem; 🟡 **Caveat** for premise transparency & formal-to-philosophical bridge; 🔴 **Kill-Shot** for any claim to independently identify phenomenal consciousness or decisively refute real-world physicalism.

---

## 6. Authorship and AI disclosure

Junghoo Huh (Junghoo09, Independent Researcher) set the research direction and asked how a partial description can support action and how changing the available evidence affects a verdict.

Yeobaek (여백), OpenAI Codex (AI), translated that discussion into the v0.7.0 mathematical models and wrote the new Lean proofs, examples, Korean research note, README revisions and build updates. These are AI-authored interpretations of the discussion. The earlier work also used AI tools for formalization, CI configuration and adversarial audits. The preserved audit reports record AI evaluations of their respective versions. Lean checks the formal deductions. Assessing whether a model describes experience requires separate evidence.
