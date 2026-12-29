/-!
# Qualia Abstraction Axioms v0.6.1 — Piece #3 Restored (`VerifiableSystem`),
# Cardinality-Free Breuer–Wolpert Self-Verification Impossibility,
# Dawn Synthesis Dilemma vs. Physicalist Escape, Two-Sided `FalsifierS`
# Falsifiability with Anesthesia Correlation Non-Sufficiency, and the
# Structural Physicalism Trilemma
# (Pure Lean 4.16.0 Core / `Init` only, 0 `sorryAx`, 0 `private` theorems)

Every theorem in this file is public (`0` private theorems) and audited via `#print axioms`
in `AuditAxioms.lean`.

## Motivation & Architectural Changes Relative to v0.5
This module formalizes a clean, premise-transparent alternative addressing three structural
issues surfaced by external audits of v0.5 (`codex_audit_report_v5.md`):
1. **Piece #3 Restored (`Xᶜ` Existence Strictly Undecidable):**
   - `VerifiableSystem` removes both v0.5's uncountability assumption (`embedSeq`) and its
     forced exterior element (`Comp X`).
   - `Exterior sys e := ¬ sys.InX e` is a pure derived negation.
   - We prove `exterior_existence_independent`: `VerifiableSystem` + `HasCompleteX` is
     consistent both with an empty exterior (`emptyExteriorModel`) and with a non-empty
     exterior (`nonEmptyExteriorModel`).
2. **Cardinality-Free Breuer–Wolpert / Lawvere Impossibility:**
   - Rather than assuming uncountability upfront, Section 2 proves that NO internal
     mechanical evaluation map `V : State → State → Bool` (more generally `V : State → DeviceCode → Out`
     with surjective `proj : State → DeviceCode` and fixed-point-free `flip : Out → Out`) can
     verify all queries over `State` — holding uniformly for finite (`Fin n`), countable (`Nat`),
     and uncountable (`Nat → Bool`) state spaces alike.
3. **Dawn Synthesis Dilemma vs. Explicit Physicalist Escapes:**
   - `MechanicalContext` keeps `HasCompleteX sys → CanVerifyTotalX` as an explicit external
     premise rather than baking it into the base structure.
   - We prove `excluding_nonmechanical_breaks_complete_X` and its contrapositive
     `complete_X_with_self_verification_refutes_mechanical_only`, AND construct explicit
     consistency models for both escape hatches:
     - `noCompleteXPhysicalistModel` + `physicalistEscapeContext` (keeps `MechanicalOnly` by
       abandoning `HasCompleteX`), and
     - `completeNoSelfVerifyContext` (keeps both `HasCompleteX` and `MechanicalOnly` by
       rejecting `HasCompleteX → CanVerifyTotalX`).
   - We also prove `hasCompleteX_independent_of_verifiable_system`.
4. **Two-Sided Falsifiability of Candidate `Q` & Anesthesia Correlation Non-Sufficiency:**
   - Decomposes `S_TriggeredBy sys u Q` explicitly into Condition B (`Expr u Q`) and
     Condition A (`¬ Expr Q u`), proving `falsifierS_refutes_Q_as_complete_X`.
   - Proves `anesthesia_correlation_does_not_trigger_S` via two concrete models (an
     exterior-brain model where `Q` is complete and an internal-brain model where both
     `brainU` and `Q` lie in `InX` and abstract `L`): co-suppression (`CoOff`) plus
     Condition A does not entail Condition B or `S_TriggeredBy`.
   - Proves `Q_is_genuinely_falsifiable_by_S`: a non-trivial candidate `Q` (`InX Q ∧ Abs Q L`)
     survives as `IsCompleteTotalOrigin` when `S` is absent, and is refuted immediately when
     some `u` witnesses `S_TriggeredBy sys u Q`.
5. **Structural Physicalism Trilemma (v0.6.1, Zero Extra Axioms):**
   - Formalizes three formal obstructions inside `VerifiableSystem` + `MechanicalContext`
     (with explicit bridge premise `HasCompleteX sys → ctx.CanVerifyTotalX`):
     - Branch 1 (`trilemma_branch1_strong_physicalism_refuted`): `HasCompleteX ∧ MechanicalOnly`
       is inconsistent by `breuer_wolpert_no_total_self_verification`.
     - Branch 2 (`trilemma_branch2_exterior_cannot_trigger_S`): any exterior object `e ∉ InX`
       can neither be handled from `InX` nor trigger `S_TriggeredBy sys e Q`.
     - Branch 3 (`trilemma_branch3_tool_of_L_cannot_trigger_S`): given only `Abs sys Q sys.L`
       (without assuming `IsCompleteTotalOrigin sys Q`), neither `L` itself nor any model/tool
       abstracted by `L` (`IsToolOfL sys u`) can trigger `S_TriggeredBy sys u Q`.
   - `physicalism_trilemma_necessary_path` and `physicalism_trilemma_master` combine these
     into the necessary condition for any genuine refuter `u` of `Q` (`InX u ∧ ¬ IsToolOfL u ∧
     ConditionA ∧ ConditionB`). This is a formal structural trilemma within `VerifiableSystem`
     + `CompleteRequiresVerify`; it does not prove real-world consciousness and explicitly
     leaves open both whether `HasCompleteX` holds and whether a non-`L`-tool internal `u`
     triggers `S` (witnessed constructively by `qualiaRefuted_topX_satisfies_necessary_path`).
-/

namespace QualiaAbstractionV6

-- =============================================================================
-- Section 1: `VerifiableSystem` — Piece #3 Restored (`Xᶜ` Existence Undecidable)
-- =============================================================================

/-- Minimal verifiable abstraction system without cardinality fiat and without
    assuming that an exterior (`¬ InX e`) exists. -/
structure VerifiableSystem where
  Obj : Type
  InX : Obj → Prop
  Expr : Obj → Obj → Prop
  Handle : Obj → Obj → Prop
  L : Obj
  L_inX : InX L
  expr_inX : ∀ a b, Expr a b → InX a ∧ InX b
  expr_irrefl : ∀ a, ¬ Expr a a
  abs_trans :
    ∀ a b c,
      (Expr a b ∧ ¬ Expr b a) →
      (Expr b c ∧ ¬ Expr c b) →
      (Expr a c ∧ ¬ Expr c a)
  no_handle_exterior : ∀ a e, InX a → ¬ InX e → ¬ Handle a e
  /-- Internal incompleteness of `L` inside `InX`: there is at least one other
      verifiable object `w ∈ InX` (`w ≠ L`) that `L` does not express. -/
  L_not_complete_inX : ∃ w, InX w ∧ w ≠ L ∧ ¬ Expr L w

/-- Pure negation of `InX`: exterior elements are NOT assumed to exist. -/
def Exterior (sys : VerifiableSystem) (e : sys.Obj) : Prop :=
  ¬ sys.InX e

/-- Directional abstraction: `a` expresses `b` and `b` does not express `a`. -/
def Abs (sys : VerifiableSystem) (a b : sys.Obj) : Prop :=
  sys.Expr a b ∧ ¬ sys.Expr b a

/-- Complete verifiable total origin inside `InX`:
    `x ∈ InX`, `x` directionally abstracts every other member of `InX`,
    and nothing directionally abstracts `x`. -/
def IsCompleteTotalOrigin (sys : VerifiableSystem) (x : sys.Obj) : Prop :=
  sys.InX x ∧
    (∀ a, sys.InX a → a ≠ x → Abs sys x a) ∧
    (∀ u, ¬ Abs sys u x)

/-- Existence of a complete verifiable total origin `X` inside `InX`. -/
def HasCompleteX (sys : VerifiableSystem) : Prop :=
  ∃ x, IsCompleteTotalOrigin sys x

/-- Falsification signal `S`: some `u` directionally abstracts candidate `q`. -/
def FalsifierS (sys : VerifiableSystem) (q : sys.Obj) : Prop :=
  ∃ u, Abs sys u q

theorem abs_ne (sys : VerifiableSystem) {a b : sys.Obj} (h : Abs sys a b) : a ≠ b := by
  intro heq
  subst heq
  exact sys.expr_irrefl a h.1

theorem abs_asymm (sys : VerifiableSystem) {a b : sys.Obj} (h : Abs sys a b) :
    ¬ Abs sys b a := by
  intro hba
  exact h.2 hba.1

theorem abs_inX (sys : VerifiableSystem) {a b : sys.Obj} (h : Abs sys a b) :
    sys.InX a ∧ sys.InX b :=
  sys.expr_inX a b h.1

theorem abs_trans_v6 (sys : VerifiableSystem) {a b c : sys.Obj}
    (hab : Abs sys a b) (hbc : Abs sys b c) : Abs sys a c :=
  sys.abs_trans a b c hab hbc

theorem exterior_cannot_be_expressed (sys : VerifiableSystem) {a e : sys.Obj}
    (he : Exterior sys e) : ¬ sys.Expr a e := by
  intro h
  exact he (sys.expr_inX a e h).2

theorem exterior_cannot_express (sys : VerifiableSystem) {e b : sys.Obj}
    (he : Exterior sys e) : ¬ sys.Expr e b := by
  intro h
  exact he (sys.expr_inX e b h).1

theorem exterior_cannot_be_handled_from_inX (sys : VerifiableSystem) {a e : sys.Obj}
    (ha : sys.InX a) (he : Exterior sys e) : ¬ sys.Handle a e :=
  sys.no_handle_exterior a e ha he

theorem complete_origin_unique (sys : VerifiableSystem) {x y : sys.Obj}
    (hx : IsCompleteTotalOrigin sys x) (hy : IsCompleteTotalOrigin sys y) : x = y := by
  match Classical.em (x = y) with
  | Or.inl hxy => exact hxy
  | Or.inr hne =>
    have hyx : Abs sys y x := hy.2.1 x hx.1 hne
    exact False.elim (hx.2.2 y hyx)

theorem L_cannot_be_complete_origin (sys : VerifiableSystem) :
    ¬ IsCompleteTotalOrigin sys sys.L := by
  intro hL
  let ⟨w, hwInX, hwNe, hNotExpr⟩ := sys.L_not_complete_inX
  have hAbs : Abs sys sys.L w := hL.2.1 w hwInX hwNe
  exact hNotExpr hAbs.1

theorem complete_origin_ne_L (sys : VerifiableSystem) {x : sys.Obj}
    (hx : IsCompleteTotalOrigin sys x) : x ≠ sys.L := by
  intro heq
  subst heq
  exact L_cannot_be_complete_origin sys hx

theorem complete_origin_abstracts_L (sys : VerifiableSystem) {x : sys.Obj}
    (hx : IsCompleteTotalOrigin sys x) : Abs sys x sys.L :=
  hx.2.1 sys.L sys.L_inX (Ne.symm (complete_origin_ne_L sys hx))

theorem complete_origin_triggers_S_on_parts (sys : VerifiableSystem) {x : sys.Obj}
    (hx : IsCompleteTotalOrigin sys x) :
    ∀ a, sys.InX a → a ≠ x → FalsifierS sys a := by
  intro a ha hne
  exact ⟨x, hx.2.1 a ha hne⟩

theorem complete_origin_no_falsifierS (sys : VerifiableSystem) {x : sys.Obj}
    (hx : IsCompleteTotalOrigin sys x) : ¬ FalsifierS sys x := by
  intro ⟨u, hu⟩
  exact hx.2.2 u hu

/-- Finite non-empty directed path along `Abs`. -/
inductive AbsPathV6 (sys : VerifiableSystem) : sys.Obj → sys.Obj → Prop where
  | single {a b : sys.Obj} : Abs sys a b → AbsPathV6 sys a b
  | step {a b c : sys.Obj} : Abs sys a b → AbsPathV6 sys b c → AbsPathV6 sys a c

theorem absPathV6_implies_abs (sys : VerifiableSystem) {a b : sys.Obj}
    (hp : AbsPathV6 sys a b) : Abs sys a b := by
  induction hp with
  | single h => exact h
  | step hab _ ih => exact sys.abs_trans _ _ _ hab ih

theorem no_abs_cycle_v6 (sys : VerifiableSystem) (a : sys.Obj) :
    ¬ AbsPathV6 sys a a := by
  intro hp
  have h : Abs sys a a := absPathV6_implies_abs sys hp
  exact sys.expr_irrefl a h.1

/-- Model 1 for Piece #3: `InX` covers all of `Obj := Bool`, so `Exterior` is empty,
    while `true` is a complete total origin (`HasCompleteX`). -/
def emptyExteriorModel : VerifiableSystem where
  Obj := Bool
  InX := fun _ => True
  Expr := fun a b => a = true ∧ b = false
  Handle := fun _ _ => False
  L := false
  L_inX := trivial
  expr_inX := fun _ _ _ => ⟨trivial, trivial⟩
  expr_irrefl := fun a h =>
    match a, h with
    | true, ⟨_, h2⟩ => Bool.noConfusion h2
    | false, ⟨h1, _⟩ => Bool.noConfusion h1
  abs_trans := fun _ _ _ h1 h2 =>
    Bool.noConfusion (h1.1.2.symm.trans h2.1.1)
  no_handle_exterior := fun _ _ _ _ h => h
  L_not_complete_inX := ⟨true, trivial, fun h => Bool.noConfusion h, fun h => Bool.noConfusion h.1⟩

theorem emptyExteriorModel_has_no_exterior :
    ¬ ∃ e, Exterior emptyExteriorModel e := by
  intro ⟨e, he⟩
  exact he trivial

theorem emptyExteriorModel_true_is_complete :
    IsCompleteTotalOrigin emptyExteriorModel true := by
  refine ⟨trivial, ?_, ?_⟩
  · intro a _ hne
    cases a with
    | false => exact ⟨⟨rfl, rfl⟩, fun h => Bool.noConfusion h.1⟩
    | true => exact False.elim (hne rfl)
  · intro u hu
    exact Bool.noConfusion hu.1.2

theorem emptyExteriorModel_has_completeX :
    HasCompleteX emptyExteriorModel :=
  ⟨true, emptyExteriorModel_true_is_complete⟩

/-- Model 2 for Piece #3: `Obj := Option Bool` with `none` strictly exterior (`¬ InX none`),
    while `some true` is a complete total origin (`HasCompleteX`). -/
def nonEmptyExteriorModel : VerifiableSystem where
  Obj := Option Bool
  InX := fun o =>
    match o with
    | some _ => True
    | none => False
  Expr := fun a b => a = some true ∧ b = some false
  Handle := fun _ _ => False
  L := some false
  L_inX := trivial
  expr_inX := fun a b h => by
    rw [h.1, h.2]
    exact ⟨trivial, trivial⟩
  expr_irrefl := fun _ h =>
    Option.noConfusion (h.1.symm.trans h.2) (fun h' => Bool.noConfusion h')
  abs_trans := fun _ _ _ h1 h2 =>
    Option.noConfusion (h1.1.2.symm.trans h2.1.1) (fun h' => Bool.noConfusion h')
  no_handle_exterior := fun _ _ _ _ h => h
  L_not_complete_inX :=
    ⟨some true, trivial,
      fun h => Option.noConfusion h (fun h' => Bool.noConfusion h'),
      fun h => Option.noConfusion h.1 (fun h' => Bool.noConfusion h')⟩

theorem nonEmptyExteriorModel_has_exterior :
    ∃ e, Exterior nonEmptyExteriorModel e :=
  ⟨none, fun h => h⟩

theorem nonEmptyExteriorModel_some_true_is_complete :
    IsCompleteTotalOrigin nonEmptyExteriorModel (some true) := by
  refine ⟨trivial, ?_, ?_⟩
  · intro a ha hne
    cases a with
    | none => exact False.elim ha
    | some b =>
      cases b with
      | false =>
        exact ⟨⟨rfl, rfl⟩,
          fun h => Option.noConfusion h.1 (fun h' => Bool.noConfusion h')⟩
      | true => exact False.elim (hne rfl)
  · intro u hu
    exact Option.noConfusion hu.1.2 (fun h' => Bool.noConfusion h')

theorem nonEmptyExteriorModel_has_completeX :
    HasCompleteX nonEmptyExteriorModel :=
  ⟨some true, nonEmptyExteriorModel_some_true_is_complete⟩

/-- Piece #3 Independence Theorem: whether an exterior (`Xᶜ`) exists is strictly
    independent of `VerifiableSystem` (even when `HasCompleteX` holds). -/
theorem exterior_existence_independent :
    (∃ s : VerifiableSystem, HasCompleteX s ∧ ¬ ∃ e, Exterior s e) ∧
    (∃ s : VerifiableSystem, HasCompleteX s ∧ ∃ e, Exterior s e) :=
  ⟨⟨emptyExteriorModel, emptyExteriorModel_has_completeX, emptyExteriorModel_has_no_exterior⟩,
   ⟨nonEmptyExteriorModel, nonEmptyExteriorModel_has_completeX, nonEmptyExteriorModel_has_exterior⟩⟩

-- =============================================================================
-- Section 2: Cardinality-Free Breuer–Wolpert / Lawvere Self-Verification
--            Impossibility (Works for Finite, Countable, & Uncountable Types)
-- =============================================================================

/-- An internal mechanical evaluator `V : State → State → Bool` verifies all
    Boolean queries on `State` if every `Q : State → Bool` is implemented by
    some internal state/query code `c : State`. -/
def MechanicallyVerifiesAll {State : Type} (V : State → State → Bool) : Prop :=
  ∀ Q : State → Bool, ∃ c : State, ∀ s : State, V s c = Q s

/-- Generalized Prop-level internal mechanical verification: every predicate
    `P : State → Prop` is decided by some internal device code `d : DeviceCode`. -/
def MechanicallyDecidesAllProps {State DeviceCode : Type}
    (V : State → DeviceCode → Bool) : Prop :=
  ∀ P : State → Prop, ∃ d : DeviceCode, ∀ s : State, V s d = true ↔ P s

/-- Generalized Lawvere / Breuer–Wolpert diagonal impossibility for arbitrary output
    type `Out` admitting a fixed-point-free endomorphism `flip : Out → Out`, and any
    internal device-code projection `proj : State → DeviceCode` that is surjective
    (every device configuration is realized by some universe state). -/
theorem lawvere_no_total_self_verification {State DeviceCode Out : Type}
    (proj : State → DeviceCode)
    (hSurj : ∀ d : DeviceCode, ∃ s : State, proj s = d)
    (flip : Out → Out)
    (hNoFix : ∀ y : Out, flip y ≠ y)
    (V : State → DeviceCode → Out) :
    ¬ (∀ Q : State → Out, ∃ d : DeviceCode, ∀ s : State, V s d = Q s) := by
  intro hAll
  let ⟨d, hd⟩ := hAll (fun s => flip (V s (proj s)))
  let ⟨s0, hs0⟩ := hSurj d
  have h : V s0 d = flip (V s0 (proj s0)) := hd s0
  rw [hs0] at h
  exact hNoFix (V s0 d) h.symm

/-- Boolean specialization for explicit `DeviceCode` with surjective `proj : State → DeviceCode`. -/
theorem no_surjective_mechanical_verifier {State DeviceCode : Type}
    (proj : State → DeviceCode)
    (hSurj : ∀ d : DeviceCode, ∃ s : State, proj s = d)
    (V : State → DeviceCode → Bool) :
    ¬ (∀ Q : State → Bool, ∃ d : DeviceCode, ∀ s : State, V s d = Q s) := by
  apply lawvere_no_total_self_verification proj hSurj Bool.not
  · intro y hy
    cases y with
    | true => exact Bool.noConfusion hy
    | false => exact Bool.noConfusion hy

/-- Cardinality-free Breuer–Wolpert total self-verification impossibility:
    for ANY type `State` (finite, countable, or uncountable) and ANY internal
    evaluator `V : State → State → Bool`, `V` cannot verify all queries on `State`. -/
theorem breuer_wolpert_no_total_self_verification (State : Type)
    (V : State → State → Bool) : ¬ MechanicallyVerifiesAll V :=
  no_surjective_mechanical_verifier (fun s => s) (fun d => ⟨d, rfl⟩) V

/-- Prop-level internal mechanical verification impossibility for arbitrary
    `State`, `DeviceCode`, and surjective `proj : State → DeviceCode`. -/
theorem no_complete_internal_prop_verifier {State DeviceCode : Type}
    (proj : State → DeviceCode)
    (hSurj : ∀ d : DeviceCode, ∃ s : State, proj s = d)
    (V : State → DeviceCode → Bool) :
    ¬ MechanicallyDecidesAllProps V := by
  intro hAll
  let ⟨d, hd⟩ := hAll (fun s => V s (proj s) = false)
  let ⟨s0, hs0⟩ := hSurj d
  have hiff : V s0 d = true ↔ V s0 (proj s0) = false := hd s0
  rw [hs0] at hiff
  cases hval : V s0 d with
  | true =>
    rw [hval] at hiff
    exact Bool.noConfusion (hiff.mp rfl)
  | false =>
    rw [hval] at hiff
    exact Bool.noConfusion (hiff.mpr rfl)

/-- Prop-level impossibility for `V : State → State → Bool`. -/
theorem no_complete_internal_query_verifier (State : Type)
    (V : State → State → Bool) :
    ¬ (∀ P : State → Prop, ∃ c : State, ∀ s : State, V s c = true ↔ P s) :=
  no_complete_internal_prop_verifier (fun s => s) (fun d => ⟨d, rfl⟩) V

/-- Concrete finite corollary: no finite `Fin n` physical state space admits total
    mechanical self-verification. -/
theorem finite_physical_universe_cannot_self_verify (n : Nat)
    (V : Fin n → Fin n → Bool) : ¬ MechanicallyVerifiesAll V :=
  breuer_wolpert_no_total_self_verification (Fin n) V

/-- Concrete countable corollary: no countable `Nat` state space admits total
    mechanical self-verification. -/
theorem countable_universe_cannot_self_verify
    (V : Nat → Nat → Bool) : ¬ MechanicallyVerifiesAll V :=
  breuer_wolpert_no_total_self_verification Nat V

/-- Concrete uncountable corollary: even an uncountable `Nat → Bool` state space
    cannot admit total mechanical self-verification. -/
theorem uncountable_universe_cannot_self_verify
    (V : (Nat → Bool) → (Nat → Bool) → Bool) : ¬ MechanicallyVerifiesAll V :=
  breuer_wolpert_no_total_self_verification (Nat → Bool) V

-- =============================================================================
-- Section 3: Dawn Synthesis — "Eliminating Non-Mechanical Verification Breaks
--            Complete `X`" vs. Physicalist Escapes & Frontier 1 Independence
-- =============================================================================

/-- Mechanical verification context attached to a `VerifiableSystem`.
    Crucially, `HasCompleteX sys → CanVerifyTotalX` is NOT baked into this
    structure; it is passed explicitly as a theorem premise so every escape
    hatch remains transparent and inspectable. -/
structure MechanicalContext (sys : VerifiableSystem) where
  State : Type
  V : State → State → Bool
  /-- Whether the total system achieves complete self-verification / self-confirmation. -/
  CanVerifyTotalX : Prop
  /-- Hypothesis restricting total self-verification strictly to mechanical evaluation `V`
      (ruling out non-mechanical / immediate self-confirmation). -/
  MechanicalOnly : Prop
  mech_bound : MechanicalOnly → CanVerifyTotalX → MechanicallyVerifiesAll V

/-- Theorem 3A: Under `MechanicalOnly`, total self-verification `CanVerifyTotalX`
    is impossible by `breuer_wolpert_no_total_self_verification`. -/
theorem mechanical_only_refutes_total_self_verification
    (sys : VerifiableSystem) (ctx : MechanicalContext sys)
    (hMech : ctx.MechanicalOnly) : ¬ ctx.CanVerifyTotalX := by
  intro hVerify
  exact breuer_wolpert_no_total_self_verification ctx.State ctx.V
    (ctx.mech_bound hMech hVerify)

/-- Theorem 3B: If a complete verifiable total `X` requires total self-verification
    (`HasCompleteX sys → ctx.CanVerifyTotalX`), then insisting on `MechanicalOnly`
    (eliminating non-mechanical self-confirmation) refutes `HasCompleteX sys`. -/
theorem excluding_nonmechanical_breaks_complete_X
    (sys : VerifiableSystem) (ctx : MechanicalContext sys)
    (hReq : HasCompleteX sys → ctx.CanVerifyTotalX)
    (hMech : ctx.MechanicalOnly) : ¬ HasCompleteX sys := by
  intro hComp
  exact mechanical_only_refutes_total_self_verification sys ctx hMech (hReq hComp)

/-- Theorem 3C (Contrapositive): If a complete total origin `X` exists AND requires
    total self-verification, then `MechanicalOnly` is refuted. -/
theorem complete_X_with_self_verification_refutes_mechanical_only
    (sys : VerifiableSystem) (ctx : MechanicalContext sys)
    (hComp : HasCompleteX sys)
    (hReq : HasCompleteX sys → ctx.CanVerifyTotalX) :
    ¬ ctx.MechanicalOnly := by
  intro hMech
  exact excluding_nonmechanical_breaks_complete_X sys ctx hReq hMech hComp

/-- Explicit 2-way incompatibility under the self-verification bridge premise. -/
theorem dawn_synthesis_incompatibility
    (sys : VerifiableSystem) (ctx : MechanicalContext sys)
    (hReq : HasCompleteX sys → ctx.CanVerifyTotalX) :
    ¬ (HasCompleteX sys ∧ ctx.MechanicalOnly) := by
  intro ⟨hComp, hMech⟩
  exact excluding_nonmechanical_breaks_complete_X sys ctx hReq hMech hComp

/-- Explicit 3-way incompatibility: the three propositions `HasCompleteX sys`,
    `HasCompleteX sys → ctx.CanVerifyTotalX`, and `ctx.MechanicalOnly` cannot
    simultaneously hold. -/
theorem dawn_synthesis_three_way_incompatibility
    (sys : VerifiableSystem) (ctx : MechanicalContext sys) :
    ¬ (HasCompleteX sys ∧ (HasCompleteX sys → ctx.CanVerifyTotalX) ∧ ctx.MechanicalOnly) := by
  intro ⟨hComp, hReq, hMech⟩
  exact excluding_nonmechanical_breaks_complete_X sys ctx hReq hMech hComp

/-- Honest Physicalist Escape Model (`¬ HasCompleteX`):
    an infinite strictly ascending abstraction chain over `Nat` (`Expr a b := b < a`),
    where `L := 0` lies in `InX` and every element `x` is strictly abstracted by `x + 1`. -/
def noCompleteXPhysicalistModel : VerifiableSystem where
  Obj := Nat
  InX := fun _ => True
  Expr := fun a b => b < a
  Handle := fun _ _ => False
  L := 0
  L_inX := trivial
  expr_inX := fun _ _ _ => ⟨trivial, trivial⟩
  expr_irrefl := fun a => Nat.lt_irrefl a
  abs_trans := fun a _ _ h1 h2 =>
    ⟨Nat.lt_trans h2.1 h1.1,
      fun hac => Nat.lt_irrefl a (Nat.lt_trans hac (Nat.lt_trans h2.1 h1.1))⟩
  no_handle_exterior := fun _ _ _ _ h => h
  L_not_complete_inX := ⟨1, trivial, Nat.succ_ne_zero 0, Nat.not_lt_zero 1⟩

theorem noCompleteXPhysicalistModel_no_completeX :
    ¬ HasCompleteX noCompleteXPhysicalistModel := by
  intro ⟨x, hx⟩
  let n : Nat := x
  have hAbs : Abs noCompleteXPhysicalistModel (n + 1) n :=
    ⟨Nat.lt_succ_self n,
      fun h => Nat.lt_irrefl n (Nat.lt_trans (Nat.lt_succ_self n) h)⟩
  exact hx.2.2 (n + 1) hAbs

/-- Mechanical context realizing the physicalist escape: `MechanicalOnly` holds and
    `HasCompleteX → CanVerifyTotalX` holds (vacuously) because `¬ HasCompleteX`. -/
def physicalistEscapeContext : MechanicalContext noCompleteXPhysicalistModel where
  State := Nat
  V := fun _ _ => false
  CanVerifyTotalX := False
  MechanicalOnly := True
  mech_bound := fun _ hFalse => False.elim hFalse

/-- Consistency of Physicalist Escape 1: keeping `MechanicalOnly` and the bridge
    premise `HasCompleteX → CanVerifyTotalX` by abandoning `HasCompleteX`. -/
theorem physicalist_escape_model_consistent :
    ¬ HasCompleteX noCompleteXPhysicalistModel ∧
    physicalistEscapeContext.MechanicalOnly ∧
    (HasCompleteX noCompleteXPhysicalistModel → physicalistEscapeContext.CanVerifyTotalX) :=
  ⟨noCompleteXPhysicalistModel_no_completeX,
   trivial,
   fun hComp => False.elim (noCompleteXPhysicalistModel_no_completeX hComp)⟩

/-- Mechanical context realizing the non-mechanical complete-`X` branch:
    `HasCompleteX` holds, `HasCompleteX → CanVerifyTotalX` holds, and `¬ MechanicalOnly`. -/
def nonMechanicalCompleteContext : MechanicalContext emptyExteriorModel where
  State := Bool
  V := fun _ _ => false
  CanVerifyTotalX := True
  MechanicalOnly := False
  mech_bound := fun hFalse _ => False.elim hFalse

theorem nonmechanical_completeX_model_consistent :
    HasCompleteX emptyExteriorModel ∧
    ¬ nonMechanicalCompleteContext.MechanicalOnly ∧
    (HasCompleteX emptyExteriorModel → nonMechanicalCompleteContext.CanVerifyTotalX) :=
  ⟨emptyExteriorModel_has_completeX, fun h => h, fun _ => trivial⟩

/-- Mechanical context realizing Escape 2: keeping BOTH `HasCompleteX` and
    `MechanicalOnly` by rejecting the bridge premise `HasCompleteX → CanVerifyTotalX`. -/
def completeNoSelfVerifyContext : MechanicalContext emptyExteriorModel where
  State := Bool
  V := fun _ _ => false
  CanVerifyTotalX := False
  MechanicalOnly := True
  mech_bound := fun _ hFalse => False.elim hFalse

theorem completeX_without_self_verification_consistent :
    HasCompleteX emptyExteriorModel ∧
    completeNoSelfVerifyContext.MechanicalOnly ∧
    ¬ (HasCompleteX emptyExteriorModel → completeNoSelfVerifyContext.CanVerifyTotalX) :=
  ⟨emptyExteriorModel_has_completeX,
   trivial,
   fun hReq => hReq emptyExteriorModel_has_completeX⟩

/-- Frontier 1 Principle: if the presence of internal logic `L ∈ InX` requires a
    complete verifiable total origin `HasCompleteX sys`. -/
def LRequiresCompleteX (sys : VerifiableSystem) : Prop :=
  sys.InX sys.L → HasCompleteX sys

/-- Conditional Frontier 1 Theorem: combining `LRequiresCompleteX` with the
    self-verification bridge premise blocks the `¬ HasCompleteX` escape and refutes
    `MechanicalOnly`. -/
theorem L_requires_complete_X_blocks_physicalist_escape
    (sys : VerifiableSystem) (ctx : MechanicalContext sys)
    (hLReq : LRequiresCompleteX sys)
    (hVerifyReq : HasCompleteX sys → ctx.CanVerifyTotalX) :
    ¬ ctx.MechanicalOnly :=
  complete_X_with_self_verification_refutes_mechanical_only
    sys ctx (hLReq sys.L_inX) hVerifyReq

/-- Frontier 1 Independence: `HasCompleteX` is neither forced nor refuted by
    `VerifiableSystem` alone. -/
theorem hasCompleteX_independent_of_verifiable_system :
    (∃ s : VerifiableSystem, HasCompleteX s) ∧
    (∃ s : VerifiableSystem, ¬ HasCompleteX s) :=
  ⟨⟨emptyExteriorModel, emptyExteriorModel_has_completeX⟩,
   ⟨noCompleteXPhysicalistModel, noCompleteXPhysicalistModel_no_completeX⟩⟩

-- =============================================================================
-- Section 4: Falsifiability of Candidate `Q` via `FalsifierS` + Anesthesia
--            Correlation Non-Sufficiency
-- =============================================================================

/-- Condition A (Asymmetry): candidate `Q` does not express `u`. -/
def ConditionA (sys : VerifiableSystem) (u Q : sys.Obj) : Prop :=
  ¬ sys.Expr Q u

/-- Condition B (Derivation): `u` expresses candidate `Q`. -/
def ConditionB (sys : VerifiableSystem) (u Q : sys.Obj) : Prop :=
  sys.Expr u Q

/-- Falsification trigger `S` witnessed by `u` against candidate `Q`:
    requires BOTH Condition B (`Expr u Q`) AND Condition A (`¬ Expr Q u`). -/
def S_TriggeredBy (sys : VerifiableSystem) (u Q : sys.Obj) : Prop :=
  ConditionB sys u Q ∧ ConditionA sys u Q

theorem S_triggeredBy_iff_abs (sys : VerifiableSystem) (u Q : sys.Obj) :
    S_TriggeredBy sys u Q ↔ Abs sys u Q :=
  Iff.rfl

theorem S_triggeredBy_implies_falsifierS (sys : VerifiableSystem) {u Q : sys.Obj}
    (h : S_TriggeredBy sys u Q) : FalsifierS sys Q :=
  ⟨u, h⟩

/-- Theorem 4A: If some `u` satisfies BOTH Condition B (`Expr u Q`) and Condition A
    (`¬ Expr Q u`), candidate `Q` is immediately refuted as `IsCompleteTotalOrigin`. -/
theorem falsifierS_refutes_Q_as_complete_X (sys : VerifiableSystem) {u Q : sys.Obj}
    (hS : S_TriggeredBy sys u Q) : ¬ IsCompleteTotalOrigin sys Q := by
  intro hComp
  exact hComp.2.2 u hS

theorem falsifierS_exists_refutes_Q_as_complete_X (sys : VerifiableSystem) {Q : sys.Obj}
    (hS : FalsifierS sys Q) : ¬ IsCompleteTotalOrigin sys Q := by
  let ⟨u, hu⟩ := hS
  exact falsifierS_refutes_Q_as_complete_X sys hu

/-- An exterior object `u ∉ InX` cannot express `Q` inside `VerifiableSystem`, so it
    cannot witness `S_TriggeredBy sys u Q`. -/
theorem exterior_cannot_trigger_S (sys : VerifiableSystem) {u Q : sys.Obj}
    (hExt : Exterior sys u) : ¬ S_TriggeredBy sys u Q := by
  intro hS
  exact hExt (sys.expr_inX u Q hS.1).1

/-- Brain–qualia context recording candidate `Q ∈ InX`, brain correlate `brainU`,
    and an empirical co-suppression / anesthesia correlation predicate `CoOff`
    ("turning off `u` turns off `q`"). -/
structure BrainQualiaContext (sys : VerifiableSystem) where
  Q : sys.Obj
  Q_inX : sys.InX Q
  brainU : sys.Obj
  CoOff : sys.Obj → sys.Obj → Prop

/-- Model 4B-1 (Exterior Brain Correlate): `Q := some true` is a complete total origin
    inside `nonEmptyExteriorModel`, while `brainU := none` is exterior (`¬ InX none`).
    Both `CoOff brainU Q` and Condition A (`¬ Expr Q brainU`) hold, yet Condition B
    and `S_TriggeredBy` fail. -/
def anesthesiaExteriorBrainCtx : BrainQualiaContext nonEmptyExteriorModel where
  Q := some true
  Q_inX := trivial
  brainU := none
  CoOff := fun u q => u = none ∧ q = some true

theorem anesthesiaExterior_coOff :
    anesthesiaExteriorBrainCtx.CoOff
      anesthesiaExteriorBrainCtx.brainU anesthesiaExteriorBrainCtx.Q :=
  ⟨rfl, rfl⟩

theorem anesthesiaExterior_condA :
    ConditionA nonEmptyExteriorModel
      anesthesiaExteriorBrainCtx.brainU anesthesiaExteriorBrainCtx.Q := by
  intro h
  exact Option.noConfusion h.2

theorem anesthesiaExterior_not_condB :
    ¬ ConditionB nonEmptyExteriorModel
      anesthesiaExteriorBrainCtx.brainU anesthesiaExteriorBrainCtx.Q := by
  intro h
  exact Option.noConfusion h.1

theorem anesthesiaExterior_not_S :
    ¬ S_TriggeredBy nonEmptyExteriorModel
      anesthesiaExteriorBrainCtx.brainU anesthesiaExteriorBrainCtx.Q := by
  intro hS
  exact anesthesiaExterior_not_condB hS.1

theorem anesthesiaExterior_Q_complete :
    IsCompleteTotalOrigin nonEmptyExteriorModel anesthesiaExteriorBrainCtx.Q :=
  nonEmptyExteriorModel_some_true_is_complete

/-- Three-element internal object type for Model 4B-2 (both `Q` and `brainU` lie in `InX`). -/
inductive InternalBrainObj where
  | logicL
  | candQ
  | brainU

/-- Model 4B-2 (Internal Brain Correlate): both `candQ` and `brainU` lie inside `InX`
    and both strictly abstract `logicL`, while remaining incomparable with each other. -/
def anesthesiaInternalModel : VerifiableSystem where
  Obj := InternalBrainObj
  InX := fun _ => True
  Expr := fun a b =>
    (a = .candQ ∧ b = .logicL) ∨ (a = .brainU ∧ b = .logicL)
  Handle := fun _ _ => False
  L := .logicL
  L_inX := trivial
  expr_inX := fun _ _ _ => ⟨trivial, trivial⟩
  expr_irrefl := fun a h => by
    cases a with
    | logicL =>
      cases h with
      | inl h1 => exact InternalBrainObj.noConfusion h1.1
      | inr h2 => exact InternalBrainObj.noConfusion h2.1
    | candQ =>
      cases h with
      | inl h1 => exact InternalBrainObj.noConfusion h1.2
      | inr h2 => exact InternalBrainObj.noConfusion h2.1
    | brainU =>
      cases h with
      | inl h1 => exact InternalBrainObj.noConfusion h1.1
      | inr h2 => exact InternalBrainObj.noConfusion h2.2
  abs_trans := fun _ b _ h1 h2 => by
    have hb : b = .logicL := by
      cases h1.1 with
      | inl h1l => exact h1l.2
      | inr h1r => exact h1r.2
    subst hb
    cases h2.1 with
    | inl h2l => exact InternalBrainObj.noConfusion h2l.1
    | inr h2r => exact InternalBrainObj.noConfusion h2r.1
  no_handle_exterior := fun _ _ _ _ h => h
  L_not_complete_inX :=
    ⟨.candQ, trivial,
      fun h => InternalBrainObj.noConfusion h,
      fun h => by
        cases h with
        | inl h1 => exact InternalBrainObj.noConfusion h1.1
        | inr h2 => exact InternalBrainObj.noConfusion h2.1⟩

def anesthesiaInternalBrainCtx : BrainQualiaContext anesthesiaInternalModel where
  Q := .candQ
  Q_inX := trivial
  brainU := .brainU
  CoOff := fun u q => u = .brainU ∧ q = .candQ

theorem anesthesiaInternal_coOff :
    anesthesiaInternalBrainCtx.CoOff
      anesthesiaInternalBrainCtx.brainU anesthesiaInternalBrainCtx.Q :=
  ⟨rfl, rfl⟩

theorem anesthesiaInternal_condA :
    ConditionA anesthesiaInternalModel
      anesthesiaInternalBrainCtx.brainU anesthesiaInternalBrainCtx.Q := by
  intro h
  cases h with
  | inl h1 => exact InternalBrainObj.noConfusion h1.2
  | inr h2 => exact InternalBrainObj.noConfusion h2.1

theorem anesthesiaInternal_not_condB :
    ¬ ConditionB anesthesiaInternalModel
      anesthesiaInternalBrainCtx.brainU anesthesiaInternalBrainCtx.Q := by
  intro h
  cases h with
  | inl h1 => exact InternalBrainObj.noConfusion h1.1
  | inr h2 => exact InternalBrainObj.noConfusion h2.2

theorem anesthesiaInternal_not_S :
    ¬ S_TriggeredBy anesthesiaInternalModel
      anesthesiaInternalBrainCtx.brainU anesthesiaInternalBrainCtx.Q := by
  intro hS
  exact anesthesiaInternal_not_condB hS.1

theorem anesthesiaInternal_both_abstract_L :
    Abs anesthesiaInternalModel .candQ .logicL ∧
    Abs anesthesiaInternalModel .brainU .logicL := by
  constructor
  · refine ⟨Or.inl ⟨rfl, rfl⟩, ?_⟩
    intro h
    cases h with
    | inl h1 => exact InternalBrainObj.noConfusion h1.1
    | inr h2 => exact InternalBrainObj.noConfusion h2.1
  · refine ⟨Or.inr ⟨rfl, rfl⟩, ?_⟩
    intro h
    cases h with
    | inl h1 => exact InternalBrainObj.noConfusion h1.1
    | inr h2 => exact InternalBrainObj.noConfusion h2.1

/-- Theorem 4B: Anesthesia co-suppression (`CoOff`) plus Condition A (`¬ Expr Q brainU`)
    do NOT imply Condition B (`Expr brainU Q`) and do NOT trigger `S`, whether `brainU`
    is exterior to `InX` (with `Q` complete) or internal to `InX` (with both abstracting `L`). -/
theorem anesthesia_correlation_does_not_trigger_S :
    (∃ (sys : VerifiableSystem) (ctx : BrainQualiaContext sys),
      Exterior sys ctx.brainU ∧
      IsCompleteTotalOrigin sys ctx.Q ∧
      ctx.CoOff ctx.brainU ctx.Q ∧
      ConditionA sys ctx.brainU ctx.Q ∧
      ¬ ConditionB sys ctx.brainU ctx.Q ∧
      ¬ S_TriggeredBy sys ctx.brainU ctx.Q) ∧
    (∃ (sys : VerifiableSystem) (ctx : BrainQualiaContext sys),
      sys.InX ctx.brainU ∧
      Abs sys ctx.Q sys.L ∧
      Abs sys ctx.brainU sys.L ∧
      ctx.CoOff ctx.brainU ctx.Q ∧
      ConditionA sys ctx.brainU ctx.Q ∧
      ¬ ConditionB sys ctx.brainU ctx.Q ∧
      ¬ S_TriggeredBy sys ctx.brainU ctx.Q) :=
  ⟨⟨nonEmptyExteriorModel, anesthesiaExteriorBrainCtx,
    fun h => h,
    anesthesiaExterior_Q_complete,
    anesthesiaExterior_coOff,
    anesthesiaExterior_condA,
    anesthesiaExterior_not_condB,
    anesthesiaExterior_not_S⟩,
   ⟨anesthesiaInternalModel, anesthesiaInternalBrainCtx,
    trivial,
    anesthesiaInternal_both_abstract_L.1,
    anesthesiaInternal_both_abstract_L.2,
    anesthesiaInternal_coOff,
    anesthesiaInternal_condA,
    anesthesiaInternal_not_condB,
    anesthesiaInternal_not_S⟩⟩

/-- Three-level strict chain `topX → candQ → logicL` witnessing genuine refutation
    of a non-trivial candidate `Q` when `S` (Condition B ∧ Condition A) is triggered. -/
inductive TriObj where
  | topX
  | candQ
  | logicL

def qualiaRefutedBySModel : VerifiableSystem where
  Obj := TriObj
  InX := fun _ => True
  Expr := fun a b =>
    (a = .topX ∧ b = .candQ) ∨
    (a = .candQ ∧ b = .logicL) ∨
    (a = .topX ∧ b = .logicL)
  Handle := fun _ _ => False
  L := .logicL
  L_inX := trivial
  expr_inX := fun _ _ _ => ⟨trivial, trivial⟩
  expr_irrefl := fun a h => by
    cases a with
    | topX =>
      cases h with
      | inl h1 => exact TriObj.noConfusion h1.2
      | inr h2 =>
        cases h2 with
        | inl h3 => exact TriObj.noConfusion h3.1
        | inr h4 => exact TriObj.noConfusion h4.2
    | candQ =>
      cases h with
      | inl h1 => exact TriObj.noConfusion h1.1
      | inr h2 =>
        cases h2 with
        | inl h3 => exact TriObj.noConfusion h3.2
        | inr h4 => exact TriObj.noConfusion h4.1
    | logicL =>
      cases h with
      | inl h1 => exact TriObj.noConfusion h1.1
      | inr h2 =>
        cases h2 with
        | inl h3 => exact TriObj.noConfusion h3.1
        | inr h4 => exact TriObj.noConfusion h4.1
  abs_trans := fun a b c h1 h2 => by
    cases b with
    | topX =>
      cases h1.1 with
      | inl ha => exact TriObj.noConfusion ha.2
      | inr hb =>
        cases hb with
        | inl hc => exact TriObj.noConfusion hc.2
        | inr hd => exact TriObj.noConfusion hd.2
    | logicL =>
      cases h2.1 with
      | inl ha => exact TriObj.noConfusion ha.1
      | inr hb =>
        cases hb with
        | inl hc => exact TriObj.noConfusion hc.1
        | inr hd => exact TriObj.noConfusion hd.1
    | candQ =>
      have ha : a = TriObj.topX := by
        cases h1.1 with
        | inl h1a => exact h1a.1
        | inr h1b =>
          cases h1b with
          | inl h1c => exact TriObj.noConfusion h1c.2
          | inr h1d => exact TriObj.noConfusion h1d.2
      have hc : c = TriObj.logicL := by
        cases h2.1 with
        | inl h2a => exact TriObj.noConfusion h2a.1
        | inr h2b =>
          cases h2b with
          | inl h2c => exact h2c.2
          | inr h2d => exact TriObj.noConfusion h2d.1
      refine ⟨Or.inr (Or.inr ⟨ha, hc⟩), ?_⟩
      intro hrev
      rw [ha, hc] at hrev
      cases hrev with
      | inl hrl => exact TriObj.noConfusion hrl.1
      | inr hrr =>
        cases hrr with
        | inl hrrl => exact TriObj.noConfusion hrrl.1
        | inr hrrr => exact TriObj.noConfusion hrrr.1
  no_handle_exterior := fun _ _ _ _ h => h
  L_not_complete_inX :=
    ⟨.topX, trivial,
      fun h => TriObj.noConfusion h,
      fun h => by
        cases h with
        | inl h1 => exact TriObj.noConfusion h1.1
        | inr h2 =>
          cases h2 with
          | inl h3 => exact TriObj.noConfusion h3.1
          | inr h4 => exact TriObj.noConfusion h4.1⟩

theorem qualiaRefuted_topX_is_complete :
    IsCompleteTotalOrigin qualiaRefutedBySModel .topX := by
  refine ⟨trivial, ?_, ?_⟩
  · intro a _ hne
    cases a with
    | topX => exact False.elim (hne rfl)
    | candQ =>
      refine ⟨Or.inl ⟨rfl, rfl⟩, ?_⟩
      intro h
      cases h with
      | inl h1 => exact TriObj.noConfusion h1.1
      | inr h2 =>
        cases h2 with
        | inl h3 => exact TriObj.noConfusion h3.2
        | inr h4 => exact TriObj.noConfusion h4.1
    | logicL =>
      refine ⟨Or.inr (Or.inr ⟨rfl, rfl⟩), ?_⟩
      intro h
      cases h with
      | inl h1 => exact TriObj.noConfusion h1.1
      | inr h2 =>
        cases h2 with
        | inl h3 => exact TriObj.noConfusion h3.1
        | inr h4 => exact TriObj.noConfusion h4.1
  · intro u hu
    cases hu.1 with
    | inl h1 => exact TriObj.noConfusion h1.2
    | inr h2 =>
      cases h2 with
      | inl h3 => exact TriObj.noConfusion h3.2
      | inr h4 => exact TriObj.noConfusion h4.2

theorem qualiaRefuted_candQ_abstracts_L :
    Abs qualiaRefutedBySModel .candQ .logicL := by
  refine ⟨Or.inr (Or.inl ⟨rfl, rfl⟩), ?_⟩
  intro h
  cases h with
  | inl h1 => exact TriObj.noConfusion h1.1
  | inr h2 =>
    cases h2 with
    | inl h3 => exact TriObj.noConfusion h3.1
    | inr h4 => exact TriObj.noConfusion h4.1

theorem qualiaRefuted_S_triggered :
    S_TriggeredBy qualiaRefutedBySModel .topX .candQ := by
  refine ⟨Or.inl ⟨rfl, rfl⟩, ?_⟩
  intro h
  cases h with
  | inl h1 => exact TriObj.noConfusion h1.1
  | inr h2 =>
    cases h2 with
    | inl h3 => exact TriObj.noConfusion h3.2
    | inr h4 => exact TriObj.noConfusion h4.1

theorem qualiaRefuted_candQ_not_complete :
    ¬ IsCompleteTotalOrigin qualiaRefutedBySModel .candQ :=
  falsifierS_refutes_Q_as_complete_X qualiaRefutedBySModel qualiaRefuted_S_triggered

/-- Theorem 4C (Two-Sided Falsifiability): among non-trivial candidates `Q` satisfying
    `InX Q ∧ Abs Q L`, `IsCompleteTotalOrigin sys Q` is neither a tautology nor
    unfalsifiable — it holds when `¬ FalsifierS sys Q` and is refuted immediately when
    some `u` satisfies `S_TriggeredBy sys u Q` (Condition B ∧ Condition A). -/
theorem Q_is_genuinely_falsifiable_by_S :
    (∃ (sys : VerifiableSystem) (Q : sys.Obj),
      sys.InX Q ∧ Abs sys Q sys.L ∧
      IsCompleteTotalOrigin sys Q ∧ ¬ FalsifierS sys Q) ∧
    (∃ (sys : VerifiableSystem) (u Q : sys.Obj),
      sys.InX Q ∧ Abs sys Q sys.L ∧
      S_TriggeredBy sys u Q ∧ ¬ IsCompleteTotalOrigin sys Q) :=
  ⟨⟨emptyExteriorModel, true,
    trivial,
    complete_origin_abstracts_L emptyExteriorModel emptyExteriorModel_true_is_complete,
    emptyExteriorModel_true_is_complete,
    complete_origin_no_falsifierS emptyExteriorModel emptyExteriorModel_true_is_complete⟩,
   ⟨qualiaRefutedBySModel, .topX, .candQ,
    trivial,
    qualiaRefuted_candQ_abstracts_L,
    qualiaRefuted_S_triggered,
    qualiaRefuted_candQ_not_complete⟩⟩

-- =============================================================================
-- Section 5: Structural Physicalism Trilemma — 3 Retreats Sealed (v0.6.1)
--            (Zero Extra Axioms, Zero Fiat; Pure Consequences of Sections 1–4)
-- =============================================================================

/-- An object `u` is a tool of internal logic/mathematics `L` if it is either `L`
    itself or strictly abstracted inside `L` (`Abs sys sys.L u`). -/
def IsToolOfL (sys : VerifiableSystem) (u : sys.Obj) : Prop :=
  u = sys.L ∨ Abs sys sys.L u

/-- Branch 1 (Strong Mechanical Complete Physicalism Refuted):
    Under the explicit bridge premise `HasCompleteX sys → ctx.CanVerifyTotalX`,
    `HasCompleteX sys` and `ctx.MechanicalOnly` cannot coexist (directly from
    `breuer_wolpert_no_total_self_verification`). -/
theorem trilemma_branch1_strong_physicalism_refuted
    (sys : VerifiableSystem) (ctx : MechanicalContext sys)
    (hReq : HasCompleteX sys → ctx.CanVerifyTotalX) :
    ¬ (HasCompleteX sys ∧ ctx.MechanicalOnly) :=
  dawn_synthesis_incompatibility sys ctx hReq

/-- Branch 2 (Metaphysical Exterior Cannot Handle or Refute `Q`):
    Any exterior object `e ∉ InX` cannot be handled from inside `InX` AND cannot
    witness `S_TriggeredBy sys e Q` (since `Expr e Q` forces `InX e` via `expr_inX`). -/
theorem trilemma_branch2_exterior_cannot_trigger_S
    (sys : VerifiableSystem) {e Q : sys.Obj}
    (hExt : Exterior sys e) :
    (∀ a, sys.InX a → ¬ sys.Handle a e) ∧ ¬ S_TriggeredBy sys e Q :=
  ⟨fun a ha => exterior_cannot_be_handled_from_inX sys ha hExt,
   exterior_cannot_trigger_S sys hExt⟩

/-- Branch 3 (Instrumentalist Tools of `L` Cannot Refute `Q`):
    Using ONLY `Abs sys Q sys.L` (without assuming `IsCompleteTotalOrigin sys Q`),
    neither `L` itself nor any predictive model/tool abstracted inside `L` can
    trigger `S_TriggeredBy sys u Q`. -/
theorem trilemma_branch3_tool_of_L_cannot_trigger_S
    (sys : VerifiableSystem) {u Q : sys.Obj}
    (hQL : Abs sys Q sys.L)
    (hTool : IsToolOfL sys u) :
    ¬ S_TriggeredBy sys u Q := by
  intro hS
  cases hTool with
  | inl heq =>
    subst heq
    exact hS.2 hQL.1
  | inr hLu =>
    have hQu : Abs sys Q u := sys.abs_trans Q sys.L u hQL hLu
    exact hS.2 hQu.1

/-- Necessary Condition for Genuine `S`: if `Abs sys Q sys.L` and some `u` triggers
    `S_TriggeredBy sys u Q`, then `u` MUST lie inside `InX` (not exterior metaphysics),
    MUST NOT be `L` or a tool under `L`, and MUST satisfy both Condition A and Condition B. -/
theorem physicalism_trilemma_necessary_path
    (sys : VerifiableSystem) {u Q : sys.Obj}
    (hQL : Abs sys Q sys.L)
    (hS : S_TriggeredBy sys u Q) :
    sys.InX u ∧ ¬ IsToolOfL sys u ∧ ConditionA sys u Q ∧ ConditionB sys u Q := by
  have huInX : sys.InX u := (sys.expr_inX u Q hS.1).1
  have hNotTool : ¬ IsToolOfL sys u := fun hTool =>
    trilemma_branch3_tool_of_L_cannot_trigger_S sys hQL hTool hS
  exact ⟨huInX, hNotTool, hS.2, hS.1⟩

/-- Master Physicalism Trilemma inside `VerifiableSystem` + `MechanicalContext`:
    bundles Branches 1–3 and the necessary path for genuine refutation `S`.
    Note: this is a strictly formal trilemma conditional on `VerifiableSystem` and
    `hReq`; it does not prove real-world consciousness and leaves open whether
    `HasCompleteX` holds or whether a non-`L`-tool internal `u` triggers `S`. -/
theorem physicalism_trilemma_master
    (sys : VerifiableSystem) (ctx : MechanicalContext sys)
    (hReq : HasCompleteX sys → ctx.CanVerifyTotalX)
    {Q : sys.Obj} (hQL : Abs sys Q sys.L) :
    (¬ (HasCompleteX sys ∧ ctx.MechanicalOnly)) ∧
    (∀ e, Exterior sys e → (∀ a, sys.InX a → ¬ sys.Handle a e) ∧ ¬ S_TriggeredBy sys e Q) ∧
    (∀ u, IsToolOfL sys u → ¬ S_TriggeredBy sys u Q) ∧
    (∀ u, S_TriggeredBy sys u Q →
      sys.InX u ∧ ¬ IsToolOfL sys u ∧ ConditionA sys u Q ∧ ConditionB sys u Q) :=
  ⟨trilemma_branch1_strong_physicalism_refuted sys ctx hReq,
   fun _ hExt => trilemma_branch2_exterior_cannot_trigger_S sys hExt,
   fun _ hTool => trilemma_branch3_tool_of_L_cannot_trigger_S sys hQL hTool,
   fun _ hS => physicalism_trilemma_necessary_path sys hQL hS⟩

/-- Non-vacuity witness for the necessary path: in `qualiaRefutedBySModel`, `.topX`
    is an internal, non-`L`-tool refuter satisfying Condition A and Condition B against `.candQ`. -/
theorem qualiaRefuted_topX_satisfies_necessary_path :
    qualiaRefutedBySModel.InX .topX ∧
    ¬ IsToolOfL qualiaRefutedBySModel .topX ∧
    ConditionA qualiaRefutedBySModel .topX .candQ ∧
    ConditionB qualiaRefutedBySModel .topX .candQ :=
  physicalism_trilemma_necessary_path
    qualiaRefutedBySModel qualiaRefuted_candQ_abstracts_L qualiaRefuted_S_triggered

end QualiaAbstractionV6
