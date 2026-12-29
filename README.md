# Qualia Abstraction Axioms in Lean 4: Directional Abstraction, Non-Circular Falsification, and a 2-Bit Circuit Impossibility Result

[![Lean 4 Kernel Verification](https://github.com/Junghoo09/qualia-abstraction-lean/actions/workflows/lean_ci.yml/badge.svg)](https://github.com/Junghoo09/qualia-abstraction-lean/actions/workflows/lean_ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

**Author:** Junghoo Huh (Independent Researcher)  
**Format:** Formal Logic & Negative-Result Note (Pure Lean 4 Core / `Init` only; zero external dependencies, zero `sorryAx`)  
**Korean Summary:** [SUMMARY_KO.md](./SUMMARY_KO.md) · **Full Unedited v0.1 Adversarial Audit:** [codex_audit_report.md](./codex_audit_report.md)

---

## 1. Honest Scope & Motivation

This repository is a **formal logic and negative-result note**, not a claim to have solved the hard problem of consciousness or built a consciousness detector.

Starting from a minimal relational axiom system (`System`) intended to formalize directional abstraction (`Abs`), origin/in-degree-zero status (`IsReal`), a non-circular candidate checklist (`IsQ`), and a falsification signal (`FalsifierS`), we subjected v0.1 to a cold-blooded adversarial audit (`Player ≠ Referee`, preserved unedited in [codex_audit_report.md](./codex_audit_report.md)).

Rather than concealing the audit's kill-shots, **v0.2 machine-verifies both halves inside Lean 4**:

1. **Positive Structural Properties:** Irreflexivity and strict asymmetry of directional abstraction (`abs_ne`, `abs_asymm`), exact equivalence `IsReal q ↔ ¬ FalsifierS q`, elimination of the designated logic object `L` (`not_isQ_L`) and bottom objects (`bottom_not_isQ`), and a 4-element finite consistency model (`toySystem`).
2. **Formal Negative Results (Impossibility & Independence):**
   - **2-Bit Combinational Circuit Impossibility (`twoBitCircuitSystem`):** A stateless 2-bit lookup gate on `Bool × Bool` — `Expr(a, z) := (a == 00) ∧ (z == 01)` with bitwise NOT complement `Comp(x) := ¬x` — satisfies `IsQ`, `IsReal`, `¬ FalsifierS`, strict irreflexivity (`Comp x ≠ x`), and involution (`Comp (Comp x) = x`). Minimal relational axioms of this form **cannot separate phenomenal candidates from trivial combinational circuits**.
   - **2×2 Logical Independence (`quadrantSystem`, `independence_2x2_single_model`, `independence_2x2`):** All four truth-table cells of `(IsQ, IsReal)` — `(T,T)`, `(T,F)`, `(F,T)`, `(F,F)` — are simultaneously satisfiable within a **single** 4-element model. This proves `IsQ` and `IsReal` are genuinely non-circular and logically independent, and that `FalsifierS` refutes `IsReal` without refuting `IsQ` (`chainCircuitSystem`).
   - **Non-Uniqueness Under Extensional Equivalence (`multiQSystem`):** Even adding `∀ x, IsReal x ↔ IsQ x` permits multiple distinct witnesses.
   - **3-Cycle Absence of Reality (`cycle3System`):** Strict asymmetry of `Abs` does not enforce acyclicity or guarantee the existence of any `IsReal` object.

---

## 2. Relation to Prior Philosophical & Formal Context

The 2-bit circuit impossibility result proved here echoes well-known structural triviality results in philosophy of mind and formal theories of consciousness:

- **Hilary Putnam (1988), *Representation and Reality*** ("Putnam's rock" triviality argument): unconstrained relational mappings allow almost any ordinary physical object to realize an arbitrary finite-state table.
- **David J. Chalmers (1996), *The Conscious Mind***: analyses of combinatorial-state implementation and the explanatory gap between purely structural/relational predicates and first-person phenomenal experience.
- **Scott Aaronson (2014), *"Why I Am Not An Integrated Information Theorist (or, The Unconscious Expander)"***: demonstrates that simple logic-gate grids and expander circuits achieve high scores under purely structural proxies for consciousness such as IIT's $\Phi$.

Our Lean 4 negative results provide a compact, machine-checked instance of this same structural barrier: purely syntactic/relational predicates (`val`, `Handle`, `Comp`, `Expr`, `L`) without independent operational grounding admit a 4-state combinational gate as a valid model.

---

## 3. Axiom System & Theorem Inventory

All definitions and proofs reside in [QualiaAbstraction.lean](./QualiaAbstraction.lean) and are axiom-audited via [AuditAxioms.lean](./AuditAxioms.lean).

### Core Definitions (`System`)
- `Abs a b := Expr a b ∧ ¬ Expr b a` (directional abstraction)
- `IsReal r := ∀ u, ¬ Abs u r` (in-degree 0)
- `IsBottom e := ∀ v, ¬ Abs e v` (out-degree 0)
- `IsQ b := val b = b ∧ ¬ Handle b (Comp b) ∧ Abs b L` (non-circular checklist omitting `IsReal`)
- `FalsifierS q := ∃ u, Abs u q` (falsification witness)
- Connection axiom: `expr_not_comp : ∀ a b, Expr a b → b ≠ Comp a`

### Machine-Verified Theorems

| Category | Theorem | Formal Statement / Role |
|---|---|---|
| **Positive** | `abs_ne` | `Abs a b → a ≠ b` (irreflexivity without a redundant axiom) |
| **Positive** | `expr_refutes_reverse_abs` / `abs_asymm` | `Expr q u → ¬ Abs u q` and `Abs a b → ¬ Abs b a` |
| **Positive** | `falsifierS_refutes_real` / `real_iff_not_falsifierS` | `FalsifierS q → ¬ IsReal q` and `IsReal q ↔ ¬ FalsifierS q` |
| **Positive** | `not_isQ_L` | `¬ IsQ sys sys.L` |
| **Positive** | `bottom_not_isQ` | `IsBottom e → ¬ IsQ e` |
| **Positive** | `contrapositive_exterior_falsification` | Classical contrapositive exterior refutation |
| **Positive (Caveated)** | `conditional_X_isQ` | Classical contrapositive implication from `∀ u, ¬ IsQ u → ¬ IsReal u` and `IsReal X` *(explicitly NOT a uniqueness theorem)* |
| **Positive** | `not_expr_reverse_insufficient_witness` | `∃ m q u, ¬ Expr q u ∧ ¬ Abs u q` |
| **Consistency** | `toySystem` (`toy_q_isQ`, `toy_q_isReal`, `toy_zero_not_isQ`, `toy_refutes_theorem7_premise`) | 4-element consistency model `{q, l, zero, out}`; `.out` simultaneously refutes Theorem 7's universal premise |
| **Negative** | `twoBitCircuit_satisfies_all_criteria` | Stateless 2-bit gate (`Bool × Bool`) satisfies `IsQ ∧ IsReal ∧ ¬ FalsifierS` with `Comp x ≠ x` and `Comp (Comp x) = x` |
| **Negative** | `falsifierS_does_not_refute_isQ` | `chainCircuitSystem` (`10 → 00 → 01`) satisfies `IsQ ∧ FalsifierS` |
| **Negative** | `independence_2x2_single_model` / `independence_2x2` | All 4 cells of `(IsQ, IsReal)` realized in a single 4-element model (`quadrantSystem`) |
| **Negative** | `multiQ_extensional_equiv` / `multiQ_non_unique` | Two distinct witnesses satisfy `IsReal ∧ IsQ` even when `∀ x, IsReal x ↔ IsQ x` |
| **Negative** | `cycle3_no_real` | 3-cycle `a → b → c → a` satisfies `System` with zero `IsReal` objects |

---

## 4. Building & Verifying Locally

Requires [elan](https://github.com/leanprover/elan) (toolchain pinned in [`lean-toolchain`](./lean-toolchain)):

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
PASS: Zero sorryAx detected across all theorems.
```

- **Zero `sorryAx`** across all 35 verified theorems.
- Only `contrapositive_exterior_falsification` and `conditional_X_isQ` invoke classical case splitting (`Classical.choice`); all other core theorems and every finite countermodel (`toySystem`, `twoBitCircuitSystem`, `chainCircuitSystem`, `quadrantSystem`, `multiQSystem`, `cycle3System`) are constructive (depending on zero axioms or `propext` alone via `simp`).

---

## 5. 한국어 요약 (Concise Korean Overview)

이 저장소는 **의식(Qualia)을 해결했다고 주장하는 프로젝트가 아니라**, 최소한의 단방향 추상화 공리계(`System`)를 Lean 4 커널로 형식화하여 **성립하는 구조적 성질과 구조적 한계(부정 결과)를 함께 기계 증명한 형식 논리 노트**입니다.

- **긍정 결과:** 단방향 추상화의 비반사성·비대칭성(`abs_ne`, `abs_asymm`), `IsReal ↔ ¬ FalsifierS`, 논리 객체 `L` 및 바닥 객체의 배제(`not_isQ_L`, `bottom_not_isQ`), 4원소 유한 무모순성 모델(`toySystem`).
- **부정 결과 (적대적 감사의 핵심 반례를 Lean 4에 직접 형식화):**
  1. **2비트 조합논리회로 불가능성 (`twoBitCircuitSystem`):** 기억도 상태도 없는 2비트 게이트 `Bool × Bool`이 `IsQ`, `IsReal`, `¬ FalsifierS`를 모두 통과함.
  2. **2×2 논리적 독립성 (`quadrantSystem`, `independence_2x2`):** `(IsQ, IsReal)`의 네 조합이 단일 4원소 모델에서 모두 실현되며, `FalsifierS`는 `IsReal`만 반증할 뿐 `IsQ`를 반증하지 못함.
  3. **비유일성 및 3-사이클 (`multiQSystem`, `cycle3System`):** `IsReal ↔ IsQ`를 가정해도 유일성은 성립하지 않으며, 비대칭성만으로는 3-사이클과 실재 부재를 막지 못함.

자세한 한국어 설명은 [SUMMARY_KO.md](./SUMMARY_KO.md)를 참고하십시오.

---

## 6. AI Assistance & Audit Disclosure

- **Conceptual design & research direction:** Junghoo Huh (Independent Researcher).
- **AI-assisted formalization:** AI coding assistants were used to translate the axioms and countermodels into Lean 4 syntax, structure the Lake project, and configure CI. All mathematical claims are verified directly by the Lean 4 kernel (`lake build` + `#print axioms`).
- **External adversarial audit (`Player ≠ Referee`):** Version 0.1 was audited by Codex; the complete unedited audit report is preserved in [codex_audit_report.md](./codex_audit_report.md), and every formal kill-shot it identified is explicitly encoded and machine-verified as a negative theorem in v0.2.
