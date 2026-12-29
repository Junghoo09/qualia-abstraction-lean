# Qualia Abstraction Axioms in Lean 4: From Minimal Negative Results (v0.2) and Restored Total-System Axioms (v0.3) to Infinite Acyclic Systems, Isomorphism Invariance, and Symmetry Breaking (v0.4)

[![Lean 4 Kernel Verification](https://github.com/Junghoo09/qualia-abstraction-lean/actions/workflows/lean_ci.yml/badge.svg)](https://github.com/Junghoo09/qualia-abstraction-lean/actions/workflows/lean_ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

**Author:** Junghoo Huh (Independent Researcher)  
**Format:** Formal Logic, Negative-Result Contrast, & Progressive Axiomatic Hardening (Pure Lean 4.16.0 Core / `Init` only; zero external dependencies, zero `sorryAx`)  
**Modules (128 verified public theorems total):**
- [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) — **v0.2** (preserved untouched: minimal relational system + formalized v0.1 negative results, **35 theorems**)
- [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) — **v0.3** (preserved untouched: restored Total-System axioms, **26 theorems**)
- [`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean) — **v0.4** (infinite embedding, strict acyclicity, non-trivial ablation, domain-scoped reality, isomorphism invariance, and automorphism symmetry breaking, **67 theorems**)

**Korean Summary:** [SUMMARY_KO.md](./SUMMARY_KO.md)  
**Unedited External Adversarial Audits (`Player ≠ Referee`):** [v0.1 (`codex_audit_report.md`)](./codex_audit_report.md) · [v0.3 (`codex_audit_report_v3.md`)](./codex_audit_report_v3.md) · [v0.4 (`codex_audit_report_v4.md`)](./codex_audit_report_v4.md)

---

## 1. Transparent Version Progression (v0.2 → v0.3 → v0.4)

This repository is a **transparent, machine-checked formal logic project** — not a claim to have solved the hard problem of consciousness or built a consciousness detector. Every prior version (`v0.2`, `v0.3`) and every unedited external adversarial audit (`codex_audit_report*.md`) is preserved intact so readers can verify exactly what each axiom eliminates and what still survives.

| Milestone | Module | Theorems (`sorryAx = 0`) | What Was Achieved | What Adversarial Audit Exposed |
|---|---|---:|---|---|
| **v0.2** | [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) | 35 | Formalized minimal relational axioms and machine-verified v0.1's kill-shots as negative theorems | 2-bit partial LUT, 2×2 `(IsQ, IsReal)` independence, multi-real non-uniqueness, 3-cycle with no origin |
| **v0.3** | [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) | 26 | Restored `InX` / `Xᶜ` domain split, `total_abstracts_parts`, completeness, and ablation; achieved internal `IsReal` existence/uniqueness | Partial LUT survived via `InX = {00, 01}`, complete 2-bit star gate (`Bool × Bool`), internal `L → B → C → L` 3-cycle, exterior `.ext` `IsReal` leak, `SurvivesWithout a u := ¬ Expr u a` auto-extension |
| **v0.4** | [`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean) | 67 | **Goal 1:** Proved Pigeonhole impossibility killing ALL finite types (`Fin n`, `Bool × Bool`, `Fin k → Bool`), universal finite acyclicity (`AbsPath`), `no_self_survival` + `dep_trans`, domain-scoped `IsRealInX`, honest `X → B → L` bridge witness, and infinite consistency (`infiniteTotalModel`). **Goal 2:** Proved `SystemIso` invariance (`non_iso_separation_necessary`) and non-circular `PlainRelAuto` symmetry breaking (`plain_auto_fixes_X`, `automorphism_transitivity_refutes_total_system`). | Infinite non-phenomenal static graphs, constant `val := fun _ => X`, modified ablation auto-extension `a ≠ u ∧ ¬ Abs u a`, cardinality-only `code : Nat → Obj` (does not force arithmetic operations), lingering Star-Root fiat, and non-homogeneous `X = P_total` survival (see Section 5 & [`codex_audit_report_v4.md`](./codex_audit_report_v4.md)) |

---

## 2. v0.4 Formal Achievements (`QualiaAbstractionV4.lean`, 67 Theorems)

All v0.4 definitions and proofs live in [`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean) under `namespace QualiaAbstractionV4`.

### Goal 1 — Eliminating Finite Circuits, Cycles, Exterior Reality Leaks, & Trivial `¬ Expr` Ablation

1. **Pure Lean 4 Core Pigeonhole Principle & Finite Circuit Impossibility:**
   - `InfiniteTotalSystem` requires an injective embedding `code : Nat → Obj` into `InX` (`code_in_X`, `code_ne_X`, `code_inj`) with `Abs L (code n)`.
   - `no_inj_nat_to_fin`: Proved by induction on `n` in pure Lean 4 Core (`Init` only).
   - `no_inj_to_fin_of_v4` & `no_finite_model_of_v4`: No finite type `Fin n` (or anything embedding injectively into `Fin n`) can be `Obj` of an `InfiniteTotalSystem`.
   - `no_2bit_circuit_model_of_v4`: Eliminates BOTH v0.2's partial 2-bit LUT AND v0.3's `completeTwoBitStar` (`Bool × Bool`).
   - `no_kbit_circuit_model_of_v4`: Eliminates EVERY finite `k`-bit combinational state space (`Fin k → Bool`) for every `k : Nat`.
2. **Strict Transitivity (`abs_trans`) & Universal Finite Acyclicity:**
   - `no_cycle2`, `no_cycle3`, `absPath_implies_abs`, and `no_abs_cycle` (via inductive `AbsPath`) permanently eliminate v0.3's internal `L → B → C → L` 3-cycle and all finite `Abs`-cycles of any length `k ≥ 1`.
3. **Non-Trivial Causal Ablation (`SurvivesWithout`):**
   - Adds `no_self_survival : ∀ a, ¬ SurvivesWithout a a` and `dep_trans` alongside `abs_implies_removal_dep`.
   - `trivial_not_expr_fails_ablation` refutes v0.3's `fun a u => ¬ Expr u a` whenever `¬ Expr a a`.
   - `code_depends_on_L_and_X` proves every `code n` depends on both `L` and `X` under removal.
   - *(Honest caveat, confirmed by Codex v0.4)*: Purely relational auto-extensions such as `fun a u => a ≠ u ∧ ¬ Abs u a` (or `¬ Expr u a` with self-loops `Expr a a`) still satisfy the three relational ablation axioms; independent physical intervention semantics remains outside pure relational first-order axioms.
4. **Domain-Scoped Reality (`IsRealInX`) & Honest Intermediate-Layer (`X → B → L`) Analysis:**
   - `IsRealInX a := InX a ∧ ∀ u, ¬ Abs u a` eliminates v0.3's exterior `.ext` `IsReal` leak (`exterior_not_isRealInX`).
   - Proves `unique_real_in_X`, `isRealInX_iff_X`, `global_isRealInX_and_isQ_iff_X`, and `isQ_and_no_falsifierS_iff_X`.
   - **Honest Witness (`intermediateBridgeModel`):** Explicitly constructs `X → B → L → code n` inside `InfiniteTotalSystem` and proves `intermediate_bridge_isQ_and_falsified` (`IsQ B ∧ FalsifierS B ∧ ¬ IsRealInX B`), showing that `IsQ` alone does not eliminate intermediate layers; also proves the sufficient condition `no_proper_above_L_makes_isQ_iff_X`.
5. **Constructive Infinite Consistency (`infiniteTotalModel`):**
   - Concrete infinite model `InfObj := originX | logicL | code (n : Nat) | ext` proving relative consistency of all `InfiniteTotalSystem` axioms (`infModel_X_isRealInX`, `infModel_X_isQ`, `infModel_ext_not_isRealInX`, `infModel_code_falsified`).

### Goal 2 — Honest Showdown: `X = Q` (Phenomenal Total) vs. `X = P_total` (Physical Total)

1. **Structural Isomorphism Invariance (`SystemIso`):**
   - `iso_preserves_all_predicates` proves `IsRealInX`, `FalsifierS`, `IsQ`, and `IsCompleteInX` are 100% invariant under any `SystemIso s1 s2`.
   - Constructs explicit isomorphic infinite models `phenomenalTotalInfModel` (`Q`) and `physicalTotalInfModel` (`P_total`) with verified isomorphism `phenomenalPhysicalIso`.
   - `non_iso_separation_necessary`: Proves inside Lean 4 that **no isomorphism-invariant predicate can accept `Q` while rejecting an isomorphic `P_total`** — separating them requires a genuine non-isomorphic structural invariant (or non-structural grounding).
2. **Non-Circular Automorphism Symmetry Breaking (`PlainRelAuto`):**
   - Defines unlabeled relational automorphisms `PlainRelAuto` preserving ONLY `(InX, Expr)` — **without assuming `toFun X = X`**.
   - `plain_auto_fixes_X`: Proves non-circularly that every `(InX, Expr)` automorphism of an `InfiniteTotalSystem` MUST fix `X` (`σ.toFun sys.X = sys.X`).
   - `automorphism_transitivity_refutes_total_system`: Proves NO completely homogeneous / observer-neutral symmetric space (`IsHomogeneousInX`, where automorphisms act transitively on `InX`) can be an `InfiniteTotalSystem`.
   - `homogeneous_int_order_cannot_be_total_system` / `symmetry_break_eliminates_symmetric_origin`: Rules out `(Int, True, <)`. *(Note from Codex v0.4 audit: because the statement assumes `∀ a, sys.InX a`, it also contradicts `comp_X_exterior` directly without invoking homogeneity; `Obj = Int ⊔ {E}` with `InX = Int` is the cleaner non-vacuous witness of homogeneity breaking.)*
   - **Honest Boundary:** A *non-homogeneous* physical universe with a privileged global root (`physicalTotalInfModel`) still fixes its root under all automorphisms and survives isomorphism invariance.

---

## 3. Historical Contrast Modules (Preserved Untouched)

- **v0.3 ([`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean), 26 theorems):** Preserved untouched as the exact snapshot audited in [`codex_audit_report_v3.md`](./codex_audit_report_v3.md).
- **v0.2 ([`QualiaAbstraction.lean`](./QualiaAbstraction.lean), 35 theorems):** Preserved untouched as the minimal relational baseline and formalized negative-result suite from [`codex_audit_report.md`](./codex_audit_report.md).

---

## 4. Building & Verifying Locally

Requires [elan](https://github.com/leanprover/elan) (pinned in [`lean-toolchain`](./lean-toolchain) to `leanprover/lean4:v4.16.0`):

```bash
lake build
lake env lean AuditAxioms.lean
```

### Verified `#print axioms` Summary (Lean 4.16.0 Kernel CI — Run `52554609907`)

Verified on `Lean (version 4.16.0, x86_64-unknown-linux-gnu, commit 128a1e6b0a82, Release)` in GitHub Actions (`lake build` + `lake env lean AuditAxioms.lean`):

- **128 / 128 public theorems audited across all three modules** (`35` in v0.2 + `26` in v0.3 + `67` in v0.4).
- **Zero `sorryAx`** detected across the entire dependency tree (`PASS: Zero sorryAx detected across all theorems.`).
- Axioms used are strictly standard Lean 4 Core axioms (`propext`, `Quot.sound`, and `Classical.choice` only where classical case splitting / `omega` / `by_cases` is invoked; core acyclicity, ablation, and structural lemmas such as `no_abs_cycle`, `trivial_not_expr_fails_ablation`, `exterior_not_isRealInX`, `X_isQ`, `iso_toFun_inj` depend on **zero axioms**).

---

## 5. External Adversarial Audit Verdict — v0.4 (`codex_audit_report_v4.md`)

An unedited, ruthless external audit (`Player ≠ Referee`) of `QualiaAbstractionV4.lean` at commit `bb50b19` is preserved verbatim in [`codex_audit_report_v4.md`](./codex_audit_report_v4.md).

### What Passed (🟢 Pass)
- **Lean 4.16.0 verification:** All 128 public theorems match `AuditAxioms.lean` with 0 `sorryAx`.
- **Complete elimination of all finite object domains:** `no_inj_nat_to_fin`, `no_inj_to_fin_of_v4`, `no_2bit_circuit_model_of_v4`, and `no_kbit_circuit_model_of_v4` cleanly eliminate v0.2's partial LUT, v0.3's `completeTwoBitStar`, and every finite `Fin n` / `k`-bit state space.
- **Universal finite `Abs`-acyclicity:** `abs_trans` + `AbsPath` + `no_abs_cycle` eliminate v0.3's internal 3-cycle and all finite `Abs`-cycles.
- **Exterior `IsRealInX` leak closed:** Scoping reality to `InX` eliminates exterior objects from `IsRealInX`.
- **Structural isomorphism invariance (`SystemIso`, `non_iso_separation_necessary`)** and **non-circular automorphism fixed-point theorem (`PlainRelAuto`, `plain_auto_fixes_X`, `automorphism_transitivity_refutes_total_system`)** are valid, non-circular formal results.

### What Still Fails / Survives (🔴 Kill-Shot / 🟡 Caveat)
- **Infinite non-phenomenal countermodels survive (Kill-Shot):** Any strict partial order `(I, A)` with a dominating root `X`, distinct `L`, and countably infinite leaves below `L`, augmented with an isolated exterior `E`, `Handle := False`, `val := fun _ => X`, and `W a u := a ≠ u ∧ ¬ A u a`, satisfies all 17 axioms of `InfiniteTotalSystem` AND `∀ a, IsQ a ↔ a = X`. Surviving infinite non-phenomenal models include static countable star graphs, ordinal $\omega + 2$ with exterior, unbounded counters, halting Turing machine configuration spaces, binary string sets, static PA syntax graphs, and `physicalTotalInfModel` (`X = P_total`).
- **Modified ablation auto-extension (Kill-Shot):** While `fun a u => ¬ Expr u a` fails when `¬ Expr a a` (and revives if reflexive self-loops `Expr a a` are added), `W a u := a ≠ u ∧ ¬ Abs u a` automatically satisfies `no_self_survival`, `dep_trans`, and `abs_implies_removal_dep` for *every* model of the remaining axioms — proving the relational ablation axioms still do not constrain underlying graph admissibility.
- **Cardinality-only `code : Nat → Obj` (Kill-Shot):** Injecting `Nat` as disconnected leaves below `L` enforces countable cardinality (`≥ ℵ₀`), not successor/addition/multiplication, provability, diagonalization, or Gödelian arithmetic.
- **Remaining structural caveats:** `total_abstracts_parts` remains a Star-Root fiat; `IsQ` alone admits infinitely many false positives (`X → Bₙ → L`); `val X = X` still admits constant functions; infinite descending `Abs`-chains remain permitted (no well-foundedness); and `homogeneous_int_order_cannot_be_total_system` is overdetermined by `all_inX` clashing directly with `comp_X_exterior`.
- **Overall Codex v0.4 Verdict:** 🟢 Pass as a conditional formal theory of infinite rooted strict partial orders, finite impossibility, and relational automorphism symmetry; 🔴 Kill-Shot as an independent theory of causal ablation, Gödelian arithmetic embedding, or ontological identification of phenomenal consciousness (`Q` vs. non-phenomenal infinite totals).

---

## 6. AI Assistance & Authorship Disclosure

- **Conceptual design & research direction:** Junghoo Huh (Independent Researcher).
- **AI-assisted formalization & auditing:** AI coding assistants translated the axioms and proofs into Lean 4 syntax, maintained Lake/CI configuration, and executed independent adversarial audits (`codex_audit_report*.md`). All mathematical claims are machine-checked directly by the Lean 4.16.0 kernel (`lake build` + `#print axioms`).
