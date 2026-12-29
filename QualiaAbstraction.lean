/-!
# Qualia Abstraction Axioms in Lean 4:
# Directional Abstraction, Non-Circular Falsification, and a 2-Bit Circuit Impossibility Result

Author: Junghoo Huh (Independent Researcher)
Version: 0.2.0

A formal logic and negative-result note written in pure Lean 4 Core (`Init` only;
zero external dependencies, zero `sorry`).

This file proves two complementary halves:
1. **Positive Structural Properties** of a minimal directional-abstraction axiom system:
   irreflexivity (`abs_ne`), strict asymmetry (`abs_asymm`), refutation of `IsReal`
   by `FalsifierS` (`falsifierS_refutes_real`), exclusion of the designated logic object `L`
   (`not_isQ_L`) and bottom objects (`bottom_not_isQ`), and a 4-element finite consistency
   model (`toySystem`).
2. **Formal Negative Results** (incorporating an adversarial audit):
   - A stateless **2-bit combinational circuit (`Bool × Bool`)** satisfies `IsQ`, `IsReal`,
     and `¬ FalsifierS` even under a strict, involutive complement operator.
   - **2×2 logical independence** of `IsQ` and `IsReal`: all four truth-table cells
     `(IsQ ∧ IsReal)`, `(IsQ ∧ ¬IsReal)`, `(¬IsQ ∧ IsReal)`, and `(¬IsQ ∧ ¬IsReal)`
     are simultaneously realized within a single 4-element model (`quadrantSystem`),
     and `FalsifierS` does not refute `IsQ` (`chainCircuitSystem`).
   - **Non-uniqueness** even under full extensional equivalence `∀ x, IsReal x ↔ IsQ x`
     (`multiQSystem`).
   - **Non-acyclicity / absence of `IsReal`** in a 3-cycle (`cycle3System`).

This formalization does NOT claim to detect or explain phenomenal consciousness.
Rather, it machine-verifies the exact boundary between what minimal relational axioms
can enforce and what they cannot separate from trivial combinational logic.
-/

namespace QualiaAbstraction

/-- Core abstract universe of objects, directional expression, handling,
    self-evaluation, complement boundaries, and designated constants `L` and `X`. -/
structure System where
  Obj : Type
  Expr : Obj → Obj → Prop
  Handle : Obj → Obj → Prop
  val : Obj → Obj
  Comp : Obj → Obj
  L : Obj
  X : Obj
  /-- Connection axiom: if `a` expresses `b`, then `b` is not `a`'s exterior (`Comp a`). -/
  expr_not_comp : ∀ a b, Expr a b → b ≠ Comp a

section Definitions

variable (sys : System)

/-- Definition 1 (Directional Abstraction `a → b`):
    `a` expresses `b`, while `b` does not express `a`.
    Note: `a ≠ b` is omitted as an axiom because it follows directly (Theorem 1). -/
def Abs (a b : sys.Obj) : Prop :=
  sys.Expr a b ∧ ¬ sys.Expr b a

/-- Definition 2 (Origin / In-Degree Zero `IsReal r`):
    No object `u` directionally abstracts `r`. -/
def IsReal (r : sys.Obj) : Prop :=
  ∀ u, ¬ Abs sys u r

/-- Definition 2b (Bottom / Out-Degree Zero `IsBottom e`):
    `e` directionally abstracts no object. -/
def IsBottom (e : sys.Obj) : Prop :=
  ∀ v, ¬ Abs sys e v

/-- Definition 3 (Non-Circular Candidate Checklist `IsQ b`):
    Deliberately excludes `IsReal b` to keep the predicate non-circular:
    1. `val b = b` (fixed point under `val`)
    2. `¬ Handle b (Comp b)` (cannot handle its designated complement)
    3. `Abs b L` (directionally abstracts the designated object `L`) -/
def IsQ (b : sys.Obj) : Prop :=
  sys.val b = b ∧ ¬ sys.Handle b (sys.Comp b) ∧ Abs sys b sys.L

/-- Definition 4 (Falsification Signal `FalsifierS q`):
    There exists some `u` that directionally abstracts `q`. -/
def FalsifierS (q : sys.Obj) : Prop :=
  ∃ u, Abs sys u q

end Definitions

section CoreTheorems

variable (sys : System)

/-- Theorem 1 (Minimal Axiom / Irreflexivity):
    Directional abstraction automatically implies `a ≠ b`. -/
theorem abs_ne {a b : sys.Obj} (h : Abs sys a b) : a ≠ b := by
  intro heq
  subst heq
  exact h.2 h.1

/-- Theorem 2 (Asymmetry Filter):
    If `q` expresses `u`, then `Abs u q` is false. -/
theorem expr_refutes_reverse_abs {q u : sys.Obj} (h : sys.Expr q u) :
    ¬ Abs sys u q := by
  intro habs
  exact habs.2 h

/-- Corollary 2b: Directional abstraction is strictly asymmetric. -/
theorem abs_asymm {a b : sys.Obj} (h : Abs sys a b) : ¬ Abs sys b a :=
  expr_refutes_reverse_abs sys h.1

/-- Theorem 3 (Falsification of `IsReal` via `FalsifierS`):
    If `FalsifierS q` holds (`∃ u, Abs u q`), then `¬ IsReal q`. -/
theorem falsifierS_refutes_real {q : sys.Obj} (hS : FalsifierS sys q) :
    ¬ IsReal sys q := by
  intro hreal
  match hS with
  | ⟨u, hu⟩ => exact hreal u hu

/-- Corollary 3b: `IsReal q` is constructively equivalent to `¬ FalsifierS q`. -/
theorem real_iff_not_falsifierS {q : sys.Obj} :
    IsReal sys q ↔ ¬ FalsifierS sys q := by
  constructor
  · intro hreal hS
    exact falsifierS_refutes_real sys hS hreal
  · intro hnotS u hu
    exact hnotS ⟨u, hu⟩

/-- Theorem 4 (Designated `L` Cannot Pass `IsQ`):
    `L` fails Check 3 because `Abs L L` is impossible by Theorem 1. -/
theorem not_isQ_L : ¬ IsQ sys sys.L := by
  intro hq
  exact abs_ne sys hq.2.2 rfl

/-- Theorem 5 (Bottom Objects Cannot Pass `IsQ`):
    Any out-degree-0 object `e` (`IsBottom e`) fails Check 3 (`Abs e L`). -/
theorem bottom_not_isQ {e : sys.Obj} (hbot : IsBottom sys e) : ¬ IsQ sys e := by
  intro hq
  exact hbot sys.L hq.2.2

/-- Theorem 6 (Contrapositive Exterior Falsification):
    If `(q = X ∧ L_in_X) → ¬ Handle L (Comp q)`, then whenever `Handle L (Comp q)` holds,
    either `q ≠ X` or `¬ L_in_X`. (Uses classical case split.) -/
theorem contrapositive_exterior_falsification
    {q : sys.Obj} {L_in_X : Prop}
    (h_orig : (q = sys.X ∧ L_in_X) → ¬ sys.Handle sys.L (sys.Comp q))
    (h_handle : sys.Handle sys.L (sys.Comp q)) :
    q ≠ sys.X ∨ ¬ L_in_X := by
  by_cases hq : q = sys.X
  · right
    intro hlin
    exact h_orig ⟨hq, hlin⟩ h_handle
  · left
    exact hq

/-- Theorem 7 (Conditional Membership via Contrapositive Implication):
    If `IsReal X` holds and every non-`IsQ` object is non-`IsReal`, then `IsQ X` follows.
    NOTE: This is strictly a classical contrapositive implication (`∀ u, IsReal u → IsQ u`
    applied to `X`). It does NOT prove uniqueness (see `multiQ_non_unique`), nor does
    its universal premise follow from `System` (see `toy_refutes_theorem7_premise`). -/
theorem conditional_X_isQ
    (hX_real : IsReal sys sys.X)
    (h_nonQ_incomplete : ∀ u, ¬ IsQ sys u → ¬ IsReal sys u) :
    IsQ sys sys.X := by
  by_cases hq : IsQ sys sys.X
  · exact hq
  · exact False.elim (h_nonQ_incomplete sys.X hq hX_real)

/-- Theorem 8 (Boundary on Non-Expression):
    `¬ Expr q u` alone does NOT imply `Abs u q`, witnessed by a 2-element model. -/
theorem not_expr_reverse_insufficient_witness :
    ∃ (m : System) (q u : m.Obj), ¬ m.Expr q u ∧ ¬ Abs m u q := by
  let m : System := {
    Obj := Bool
    Expr := fun _ _ => False
    Handle := fun _ _ => False
    val := fun x => x
    Comp := fun x => !x
    L := false
    X := true
    expr_not_comp := fun _ _ h => False.elim h
  }
  exact ⟨m, true, false, fun h => h, fun h => h.1⟩

end CoreTheorems

section ConsistencyModel

/-!
## 1. Constructive 4-Element Consistency Model (`toySystem`)

Constructs a 4-element universe `{q, l, zero, out}` demonstrating that:
1. `System` is consistent (non-vacuous).
2. `q` satisfies `IsQ q`, `IsReal q`, and `¬ FalsifierS q`.
3. `zero` passes Checks 1 & 2, fails Check 3 (`¬ IsQ zero`), and is not `IsReal`.
4. `out` is unrelated to `q` (`¬ Expr q out ∧ ¬ Abs out q`), satisfies `IsReal out`,
   and fails `IsQ out`, refuting Theorem 7's universal premise in `toySystem`.
-/

inductive ToyObj where
  | q    -- Origin candidate
  | l    -- Designated Logic object
  | zero -- Bottom object in this model
  | out  -- Exterior / isolated object
  deriving DecidableEq

def toyExpr : ToyObj → ToyObj → Prop
  | .q, .l    => True
  | .q, .zero => True
  | .l, .zero => True
  | _,  _     => False

def toyComp : ToyObj → ToyObj
  | .out => .q
  | _    => .out

def toySystem : System where
  Obj := ToyObj
  Expr := toyExpr
  Handle := toyExpr
  val := fun x => x
  Comp := toyComp
  L := .l
  X := .q
  expr_not_comp := by
    intro a b h
    cases a <;> cases b <;> simp [toyExpr, toyComp] at h ⊢

theorem toy_q_isQ : IsQ toySystem .q :=
  ⟨rfl, fun h => h, ⟨trivial, fun h => h⟩⟩

theorem toy_q_isReal : IsReal toySystem .q := by
  intro u hu
  cases u <;> exact hu.1

theorem toy_q_no_falsifier : ¬ FalsifierS toySystem .q := by
  intro hS
  exact falsifierS_refutes_real toySystem hS toy_q_isReal

theorem toy_zero_passes_1_and_2 :
    toySystem.val .zero = .zero ∧ ¬ toySystem.Handle .zero (toySystem.Comp .zero) :=
  ⟨rfl, fun h => h⟩

theorem toy_zero_not_isQ : ¬ IsQ toySystem .zero := by
  intro hq
  exact hq.2.2.1

theorem toy_zero_not_isReal : ¬ IsReal toySystem .zero := by
  intro hreal
  exact hreal .q ⟨trivial, fun h => h⟩

theorem toy_out_unrelated :
    ¬ toySystem.Expr .q .out ∧ ¬ Abs toySystem .out .q :=
  ⟨fun h => h, fun h => h.1⟩

theorem toy_out_isReal : IsReal toySystem .out := by
  intro u hu
  cases u <;> exact hu.1

theorem toy_out_not_isQ : ¬ IsQ toySystem .out := by
  intro hq
  exact hq.2.2.1

/-- `toySystem` itself refutes the universal premise of Theorem 7 (`∀ u, ¬ IsQ u → ¬ IsReal u`). -/
theorem toy_refutes_theorem7_premise :
    ¬ (∀ u, ¬ IsQ toySystem u → ¬ IsReal toySystem u) := by
  intro h
  exact h .out toy_out_not_isQ toy_out_isReal

end ConsistencyModel

section NegativeResults

/-!
## 2. Formal Negative Results (Impossibility & Independence Theorems)

The following countermodels machine-verify the structural limitations exposed
during adversarial audit:
1. `twoBitCircuitSystem`: a stateless 2-bit combinational LUT on `Bool × Bool`
   satisfies `IsQ`, `IsReal`, and `¬ FalsifierS` even when `Comp` is strictly
   irreflexive (`Comp x ≠ x`) and involutive (`Comp (Comp x) = x`).
2. `chainCircuitSystem`: adding a single arrow `10 → 00 → 01` yields `IsQ ∧ FalsifierS`,
   proving `FalsifierS` refutes `IsReal` but does NOT refute `IsQ`.
3. `quadrantSystem`: all 4 cells of `(IsQ, IsReal)` coexist in a single 4-element model,
   proving strict 2×2 logical independence.
4. `multiQSystem`: even under `∀ x, IsReal x ↔ IsQ x`, two distinct objects satisfy
   both `IsReal` and `IsQ` (non-uniqueness).
5. `cycle3System`: a 3-cycle `a → b → c → a` satisfies all `System` axioms while
   containing zero `IsReal` objects.
-/

/-- 2-bit bitwise NOT complement on `Bool × Bool`. -/
def twoBitComp (x : Bool × Bool) : Bool × Bool :=
  (!x.1, !x.2)

theorem twoBitComp_ne : ∀ x : Bool × Bool, twoBitComp x ≠ x := by
  intro ⟨b1, b2⟩ h
  cases b1 <;> cases b2 <;> simp [twoBitComp] at h

theorem twoBitComp_involutive : ∀ x : Bool × Bool, twoBitComp (twoBitComp x) = x := by
  intro ⟨b1, b2⟩
  cases b1 <;> cases b2 <;> rfl

/-- Stateless 2-bit combinational gate: `Expr(a, z) := (a == 00) AND (z == 01)`. -/
def twoBitExpr (a z : Bool × Bool) : Prop :=
  a = (false, false) ∧ z = (false, true)

/-- 2-bit combinational circuit instance of `System` (`00` = target, `01` = L, `10` = aux, `11` = exterior). -/
def twoBitCircuitSystem : System where
  Obj := Bool × Bool
  Expr := twoBitExpr
  Handle := twoBitExpr
  val := fun x => x
  Comp := twoBitComp
  L := (false, true)
  X := (false, false)
  expr_not_comp := by
    intro a b ⟨ha, hb⟩ hcomp
    subst ha
    subst hb
    simp [twoBitComp] at hcomp

theorem twoBitCircuit_isQ : IsQ twoBitCircuitSystem (false, false) := by
  refine ⟨rfl, ?_, ?_⟩
  · intro ⟨_, hfalse⟩
    simp [twoBitCircuitSystem, twoBitComp] at hfalse
  · refine ⟨⟨rfl, rfl⟩, ?_⟩
    intro ⟨hfalse, _⟩
    cases hfalse

theorem twoBitCircuit_isReal : IsReal twoBitCircuitSystem (false, false) := by
  intro u ⟨⟨_, hfalse⟩, _⟩
  cases hfalse

theorem twoBitCircuit_no_falsifier : ¬ FalsifierS twoBitCircuitSystem (false, false) := by
  intro hS
  exact falsifierS_refutes_real twoBitCircuitSystem hS twoBitCircuit_isReal

/-- Impossibility Result: A stateless 2-bit combinational circuit satisfies `IsQ`, `IsReal`,
    and `¬ FalsifierS`, even with a strictly irreflexive and involutive complement `Comp`. -/
theorem twoBitCircuit_satisfies_all_criteria :
    ∃ (m : System) (b : m.Obj),
      IsQ m b ∧
      IsReal m b ∧
      ¬ FalsifierS m b ∧
      (∀ x, m.Comp x ≠ x) ∧
      (∀ x, m.Comp (m.Comp x) = x) :=
  ⟨twoBitCircuitSystem, (false, false),
    twoBitCircuit_isQ,
    twoBitCircuit_isReal,
    twoBitCircuit_no_falsifier,
    twoBitComp_ne,
    twoBitComp_involutive⟩

/-! ### Countermodel 2: `FalsifierS` Does Not Refute `IsQ` (`10 → 00 → 01`) -/

def chainExpr (a z : Bool × Bool) : Prop :=
  (a = (true, false) ∧ z = (false, false)) ∨
  (a = (false, false) ∧ z = (false, true))

def chainCircuitSystem : System where
  Obj := Bool × Bool
  Expr := chainExpr
  Handle := chainExpr
  val := fun x => x
  Comp := twoBitComp
  L := (false, true)
  X := (false, false)
  expr_not_comp := by
    intro a b h hcomp
    cases h with
    | inl h1 =>
      have ⟨ha, hb⟩ := h1
      subst ha; subst hb
      simp [twoBitComp] at hcomp
    | inr h2 =>
      have ⟨ha, hb⟩ := h2
      subst ha; subst hb
      simp [twoBitComp] at hcomp

theorem chain_b_isQ : IsQ chainCircuitSystem (false, false) := by
  refine ⟨rfl, ?_, ?_⟩
  · intro h
    cases h with
    | inl h1 => exact Bool.noConfusion (Prod.mk.inj h1.1).1
    | inr h2 => exact Bool.noConfusion (Prod.mk.inj h2.2).1
  · refine ⟨Or.inr ⟨rfl, rfl⟩, ?_⟩
    intro h
    cases h with
    | inl h1 => exact Bool.noConfusion (Prod.mk.inj h1.1).1
    | inr h2 => exact Bool.noConfusion (Prod.mk.inj h2.1).2

theorem chain_b_falsifierS : FalsifierS chainCircuitSystem (false, false) := by
  refine ⟨(true, false), Or.inl ⟨rfl, rfl⟩, ?_⟩
  intro h
  cases h with
  | inl h1 => exact Bool.noConfusion (Prod.mk.inj h1.1).1
  | inr h2 => exact Bool.noConfusion (Prod.mk.inj h2.2).1

theorem chain_b_not_isReal : ¬ IsReal chainCircuitSystem (false, false) :=
  falsifierS_refutes_real chainCircuitSystem chain_b_falsifierS

/-- `FalsifierS` refutes `IsReal`, but is strictly compatible with `IsQ`. -/
theorem falsifierS_does_not_refute_isQ :
    ∃ (m : System) (b : m.Obj), IsQ m b ∧ FalsifierS m b :=
  ⟨chainCircuitSystem, (false, false), chain_b_isQ, chain_b_falsifierS⟩

/-! ### Countermodel 3: 2×2 Logical Independence of `IsQ` and `IsReal` -/

inductive QuadObj where
  | qReal -- IsQ ∧ IsReal
  | qFake -- IsQ ∧ ¬ IsReal
  | out   -- ¬ IsQ ∧ IsReal
  | l     -- ¬ IsQ ∧ ¬ IsReal
  deriving DecidableEq

def quadExpr : QuadObj → QuadObj → Prop
  | .qReal, .l     => True
  | .out,   .qFake => True
  | .qFake, .l     => True
  | _,      _      => False

def quadComp : QuadObj → QuadObj
  | .out => .qReal
  | _    => .out

def quadrantSystem : System where
  Obj := QuadObj
  Expr := quadExpr
  Handle := quadExpr
  val := fun x => x
  Comp := quadComp
  L := .l
  X := .qReal
  expr_not_comp := by
    intro a b h
    cases a <;> cases b <;> simp [quadExpr, quadComp] at h ⊢

/-- Single-Model 2×2 Independence Theorem:
    All four Boolean combinations of `(IsQ, IsReal)` coexist in one 4-element `System`. -/
theorem independence_2x2_single_model :
    ∃ (m : System),
      (∃ a : m.Obj, IsQ m a ∧ IsReal m a) ∧
      (∃ b : m.Obj, IsQ m b ∧ ¬ IsReal m b) ∧
      (∃ c : m.Obj, ¬ IsQ m c ∧ IsReal m c) ∧
      (∃ d : m.Obj, ¬ IsQ m d ∧ ¬ IsReal m d) := by
  refine ⟨quadrantSystem, ?_, ?_, ?_, ?_⟩
  · refine ⟨.qReal, ⟨rfl, fun h => h, ⟨trivial, fun h => h⟩⟩, ?_⟩
    intro u hu
    cases u <;> exact hu.1
  · refine ⟨.qFake, ⟨rfl, fun h => h, ⟨trivial, fun h => h⟩⟩, ?_⟩
    intro hreal
    exact hreal .out ⟨trivial, fun h => h⟩
  · refine ⟨.out, ?_, ?_⟩
    · intro hq
      exact hq.2.2.1
    · intro u hu
      cases u <;> exact hu.1
  · refine ⟨.l, not_isQ_L quadrantSystem, ?_⟩
    intro hreal
    exact hreal .qReal ⟨trivial, fun h => h⟩

/-- Cross-Model 2×2 Independence Theorem (standard form):
    Neither `IsQ → IsReal`, `IsReal → IsQ`, `IsQ → ¬IsReal`, nor `¬IsQ → IsReal`
    is derivable from `System`. -/
theorem independence_2x2 :
    (∃ (m : System) (a : m.Obj), IsQ m a ∧ IsReal m a) ∧
    (∃ (m : System) (b : m.Obj), IsQ m b ∧ ¬ IsReal m b) ∧
    (∃ (m : System) (c : m.Obj), ¬ IsQ m c ∧ IsReal m c) ∧
    (∃ (m : System) (d : m.Obj), ¬ IsQ m d ∧ ¬ IsReal m d) :=
  ⟨⟨twoBitCircuitSystem, (false, false), twoBitCircuit_isQ, twoBitCircuit_isReal⟩,
   ⟨chainCircuitSystem, (false, false), chain_b_isQ, chain_b_not_isReal⟩,
   ⟨toySystem, .out, toy_out_not_isQ, toy_out_isReal⟩,
   ⟨toySystem, .zero, toy_zero_not_isQ, toy_zero_not_isReal⟩⟩

/-! ### Countermodel 4: Non-Uniqueness Even Under `∀ x, IsReal x ↔ IsQ x` -/

def multiQExpr (a z : Bool × Bool) : Prop :=
  (a = (false, false) ∧ z = (false, true)) ∨
  (a = (true, true)   ∧ z = (false, true)) ∨
  (a = (false, false) ∧ z = (true, false))

def multiQSystem : System where
  Obj := Bool × Bool
  Expr := multiQExpr
  Handle := multiQExpr
  val := fun x => x
  Comp := twoBitComp
  L := (false, true)
  X := (false, false)
  expr_not_comp := by
    intro a b h hcomp
    cases h with
    | inl h1 =>
      have ⟨ha, hb⟩ := h1
      subst ha; subst hb
      simp [twoBitComp] at hcomp
    | inr h2 =>
      cases h2 with
      | inl h21 =>
        have ⟨ha, hb⟩ := h21
        subst ha; subst hb
        simp [twoBitComp] at hcomp
      | inr h22 =>
        have ⟨ha, hb⟩ := h22
        subst ha; subst hb
        simp [twoBitComp] at hcomp

theorem multiQ_extensional_equiv :
    ∀ x : multiQSystem.Obj, IsReal multiQSystem x ↔ IsQ multiQSystem x := by
  intro ⟨b1, b2⟩
  cases b1 <;> cases b2
  · -- (false, false): both IsReal and IsQ hold
    constructor
    · intro _
      refine ⟨rfl, ?_, Or.inl ⟨rfl, rfl⟩, ?_⟩
      · intro h
        match h with
        | Or.inl ⟨_, h⟩ => simp [multiQSystem, twoBitComp] at h
        | Or.inr (Or.inl ⟨h, _⟩) => simp [multiQSystem, twoBitComp] at h
        | Or.inr (Or.inr ⟨_, h⟩) => simp [multiQSystem, twoBitComp] at h
      · intro h
        match h with
        | Or.inl ⟨h, _⟩ => simp [multiQSystem] at h
        | Or.inr (Or.inl ⟨h, _⟩) => simp [multiQSystem] at h
        | Or.inr (Or.inr ⟨h, _⟩) => simp [multiQSystem] at h
    · intro _ u hu
      match hu.1 with
      | Or.inl ⟨_, h⟩ => simp at h
      | Or.inr (Or.inl ⟨_, h⟩) => simp at h
      | Or.inr (Or.inr ⟨_, h⟩) => simp at h
  · -- (false, true) = L: neither IsReal nor IsQ holds
    constructor
    · intro hreal
      exfalso
      refine hreal (false, false) ⟨Or.inl ⟨rfl, rfl⟩, ?_⟩
      intro h
      match h with
      | Or.inl ⟨h, _⟩ => simp at h
      | Or.inr (Or.inl ⟨h, _⟩) => simp at h
      | Or.inr (Or.inr ⟨h, _⟩) => simp at h
    · intro hq
      exact False.elim (not_isQ_L multiQSystem hq)
  · -- (true, false): neither IsReal nor IsQ holds
    constructor
    · intro hreal
      exfalso
      refine hreal (false, false) ⟨Or.inr (Or.inr ⟨rfl, rfl⟩), ?_⟩
      intro h
      match h with
      | Or.inl ⟨h, _⟩ => simp at h
      | Or.inr (Or.inl ⟨h, _⟩) => simp at h
      | Or.inr (Or.inr ⟨h, _⟩) => simp at h
    · intro hq
      match hq.2.2.1 with
      | Or.inl ⟨h, _⟩ => simp at h
      | Or.inr (Or.inl ⟨h, _⟩) => simp at h
      | Or.inr (Or.inr ⟨h, _⟩) => simp at h
  · -- (true, true): both IsReal and IsQ hold
    constructor
    · intro _
      refine ⟨rfl, ?_, Or.inr (Or.inl ⟨rfl, rfl⟩), ?_⟩
      · intro h
        match h with
        | Or.inl ⟨h, _⟩ => simp [multiQSystem, twoBitComp] at h
        | Or.inr (Or.inl ⟨_, h⟩) => simp [multiQSystem, twoBitComp] at h
        | Or.inr (Or.inr ⟨h, _⟩) => simp [multiQSystem, twoBitComp] at h
      · intro h
        match h with
        | Or.inl ⟨h, _⟩ => simp [multiQSystem] at h
        | Or.inr (Or.inl ⟨h, _⟩) => simp [multiQSystem] at h
        | Or.inr (Or.inr ⟨h, _⟩) => simp [multiQSystem] at h
    · intro _ u hu
      match hu.1 with
      | Or.inl ⟨_, h⟩ => simp at h
      | Or.inr (Or.inl ⟨_, h⟩) => simp at h
      | Or.inr (Or.inr ⟨_, h⟩) => simp at h

/-- Even when `IsReal` and `IsQ` coincide extensionally (`∀ x, IsReal x ↔ IsQ x`),
    uniqueness fails: two distinct objects `(false, false)` and `(true, true)` both satisfy both. -/
theorem multiQ_non_unique :
    (∀ x, IsReal multiQSystem x ↔ IsQ multiQSystem x) ∧
    IsReal multiQSystem (false, false) ∧ IsQ multiQSystem (false, false) ∧
    IsReal multiQSystem (true, true)   ∧ IsQ multiQSystem (true, true) ∧
    ((false, false) : Bool × Bool) ≠ (true, true) := by
  have h00_real : IsReal multiQSystem (false, false) := by
    intro u hu
    match hu.1 with
    | Or.inl ⟨_, h⟩ => simp at h
    | Or.inr (Or.inl ⟨_, h⟩) => simp at h
    | Or.inr (Or.inr ⟨_, h⟩) => simp at h
  have h11_real : IsReal multiQSystem (true, true) := by
    intro u hu
    match hu.1 with
    | Or.inl ⟨_, h⟩ => simp at h
    | Or.inr (Or.inl ⟨_, h⟩) => simp at h
    | Or.inr (Or.inr ⟨_, h⟩) => simp at h
  exact ⟨multiQ_extensional_equiv,
         h00_real, (multiQ_extensional_equiv (false, false)).mp h00_real,
         h11_real, (multiQ_extensional_equiv (true, true)).mp h11_real,
         by decide⟩

/-! ### Countermodel 5: 3-Cycle Without Any `IsReal` Object -/

inductive Cycle3Obj where
  | a | b | c
  deriving DecidableEq

def cycle3Expr : Cycle3Obj → Cycle3Obj → Prop
  | .a, .b => True
  | .b, .c => True
  | .c, .a => True
  | _,  _  => False

def cycle3Comp : Cycle3Obj → Cycle3Obj
  | .a => .c
  | .b => .a
  | .c => .b

def cycle3System : System where
  Obj := Cycle3Obj
  Expr := cycle3Expr
  Handle := cycle3Expr
  val := fun x => x
  Comp := cycle3Comp
  L := .c
  X := .a
  expr_not_comp := by
    intro x y h
    cases x <;> cases y <;> simp [cycle3Expr, cycle3Comp] at h ⊢

/-- Strict asymmetry of `Abs` does NOT prevent 3-cycles or guarantee existence of any `IsReal` object. -/
theorem cycle3_no_real : ∀ r : cycle3System.Obj, ¬ IsReal cycle3System r := by
  intro r hreal
  cases r with
  | a => exact hreal .c ⟨trivial, fun h => h⟩
  | b => exact hreal .a ⟨trivial, fun h => h⟩
  | c => exact hreal .b ⟨trivial, fun h => h⟩

end NegativeResults

end QualiaAbstraction
