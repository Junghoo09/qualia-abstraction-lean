/-!
# Qualia Abstraction Axioms v0.5 — Cantor-Boolean Mereological Total-System,
# Operational State-Subtraction Ablation, Internal Arithmetic, Non-Degenerate Reflective `val`,
# and the 4-Theorem Goal 2 Verdict (Pure Lean 4.16.0 Core / `Init` only, 0 `sorryAx`)

Every theorem in this file is public (`0` private theorems) and audited via `#print axioms`
in `AuditAxioms.lean`.

## Summary of Structural Hardening Beyond v0.4
1. **Elimination of Star-Root Fiat (`X` Derived, Not Declared):**
   - `CantorBooleanTotalSystem` does NOT declare `X : Obj` as a structure field.
   - Instead, `(InX, PartOf, join, meet, bot, rem)` forms a mereological bounded lattice with
     relative internal complement `rem`, and `derivedX := join L (rem L)` is a derived `def`
     (proved independent of the choice of `L`: `∀ a, InX a → join a (rem a) = derivedX`).
   - `exists_unique_origin_derived`, `L_ne_derivedX_thm` (derived via Cantor diagonalization),
     and `total_abstracts_parts_derived` are all proved as theorems.
2. **Operational Ablation (`remove : Obj → Obj → Obj`) & Refutation of All Linear Orders:**
   - `SurvivesWithout` is NOT a primitive predicate field.
   - `remove a u` models internal state subtraction `a \ u`, yielding two derived predicates:
     - `SurvivesPartial a u := InX a ∧ InX u ∧ remove a u ≠ bot` (non-annihilation)
     - `SurvivesIntact a u := InX a ∧ InX u ∧ a ≠ bot ∧ remove a u = a` (invariance under intervention)
   - Refutes unconditionally all three purely relational auto-extensions (`¬ Expr u a`,
     `a ≠ u ∧ ¬ Expr u a`, `a ≠ u ∧ ¬ Abs u a`) against `SurvivesIntact`.
   - Proves `no_linear_order_admits_remove` and `no_linear_order_admits_ablation`, ruling out
     every linearly ordered structure (including ordinal `ω + 2` with exterior).
3. **Internal Arithmetic (`num, addOp, mulOp`) & Non-Degenerate Reflective `val`:**
   - Embeds internal arithmetic operations `(num, addOp, mulOp)` inside `L` (`add_hom`, `mul_hom`).
   - Constrains `val` to be monotone, contractive, non-constant, and non-identity on `InX`,
     refuting both `val := fun _ => c` (`const_val_fails_v5`) and `val := id` (`id_val_fails_v5`).
4. **Cantor-Tarski Diagonalization & Uncountable Consistency (`v5BooleanModel`):**
   - Requires an uncountable embedding `embedSeq : (Nat → Bool) ↪ InX` and countable expression
     scope for `L` (`enumL : Nat → Obj`), proving `cantor_diagonal_unexpressible_in_L` and
     `no_countable_model_of_v5` (ruling out `Nat`, `Option Nat`, `List Bool`, all `Fin n`,
     `Bool × Bool`, and all `Fin k → Bool`).
   - Proves relative consistency via the constructive uncountable Boolean algebra
     `FinCofinEven × PowersetOdd` (`v5BooleanModel`), and honestly witnesses a local intermediate
     `IsQ` part that fails `IsTotalQ` and `IsRealInX` (`intermediate_part_can_be_local_isQ`).
5. **Goal 2 — The 4-Theorem Verdict (`Q` vs. `P_total`, Zero Fiat Smuggling):**
   - **Theorem A (`v5_non_iso_separation_necessary`):** Structural isomorphism barrier between
     isomorphic uncountable copies `phenomenalV5Model` (`Q`) and `physicalV5Model` (`P_total`).
   - **Theorem B (`option_int_homogeneous_refuted_purely_by_symmetry`):** Non-overdetermined
     symmetry breaking using `Option Int` (with explicit exterior `none`, avoiding v0.4's
     `all_inX` overdetermination).
   - **Theorem C (`no_countable_model_of_v5` / `cantor_diagonal_unexpressible_in_L`):**
     Eliminates all finite, countable, and Turing-enumerable substrates.
   - **Theorem D (`anti_illusionist_grounding_independent_of_v5`):** Proves both that
     `AntiIllusionistGrounding` refutes `ZombieIllusionism` and forces `Immediate derivedX`, AND
     that `AntiIllusionistGrounding` is strictly logically independent of `CantorBooleanTotalSystem`
     via `functionalIllusionLayer` and `phenomenalGroundedLayer` over the exact same `v5BooleanModel`.
-/

namespace QualiaAbstractionV5

/-- v0.5 Cantor-Boolean Mereological Total-System.
    Crucially:
    - Does NOT declare `X : Obj` as a field (`derivedX := join L (rem L)` is derived).
    - Does NOT declare `SurvivesWithout` as a primitive relation (derived from `remove`).
    - Does NOT assume `total_abstracts_parts` or `L ≠ derivedX` as axioms (both derived). -/
structure CantorBooleanTotalSystem where
  Obj : Type
  InX : Obj → Prop
  L : Obj
  bot : Obj
  -- Mereological partial order and bounded lattice on `InX`
  PartOf : Obj → Obj → Prop
  partOf_refl : ∀ a, PartOf a a
  partOf_antisymm : ∀ a b, PartOf a b → PartOf b a → a = b
  partOf_trans : ∀ a b c, PartOf a b → PartOf b c → PartOf a c
  L_inX : InX L
  bot_inX : InX bot
  bot_ne_L : bot ≠ L
  bot_le : ∀ a, InX a → PartOf bot a
  join : Obj → Obj → Obj
  meet : Obj → Obj → Obj
  join_inX : ∀ a b, InX a → InX b → InX (join a b)
  le_join_left : ∀ a b, InX a → InX b → PartOf a (join a b)
  le_join_right : ∀ a b, InX a → InX b → PartOf b (join a b)
  join_le : ∀ a b c, InX a → InX b → InX c → PartOf a c → PartOf b c → PartOf (join a b) c
  meet_inX : ∀ a b, InX a → InX b → InX (meet a b)
  meet_le_left : ∀ a b, InX a → InX b → PartOf (meet a b) a
  meet_le_right : ∀ a b, InX a → InX b → PartOf (meet a b) b
  le_meet : ∀ a b c, InX a → InX b → InX c → PartOf c a → PartOf c b → PartOf c (meet a b)
  -- Relative internal complement (`rem`), used to derive the top origin `derivedX`
  rem : Obj → Obj
  rem_inX : ∀ a, InX a → InX (rem a)
  join_rem_covers : ∀ a c, InX a → InX c → PartOf c (join a (rem a))
  -- Operational state-subtraction operator (`remove a u` = `a \ u`)
  remove : Obj → Obj → Obj
  remove_inX : ∀ a u, InX a → InX u → InX (remove a u)
  remove_le : ∀ a u, InX a → InX u → PartOf (remove a u) a
  remove_disjoint : ∀ a u, InX a → InX u → meet (remove a u) u = bot
  remove_covers : ∀ a u, InX a → InX u → PartOf a (join (remove a u) u)
  -- Core relational / operational fields
  Expr : Obj → Obj → Prop
  Handle : Obj → Obj → Prop
  val : Obj → Obj
  Comp : Obj → Obj
  -- Core abstraction & mereological correspondence axioms
  expr_inX : ∀ a b, Expr a b → InX a ∧ InX b
  expr_irrefl : ∀ a, ¬ Expr a a
  expr_implies_partOf : ∀ a b, Expr a b → PartOf b a
  proper_part_abstracted : ∀ a b, InX a → InX b → PartOf a b → a ≠ b → (Expr b a ∧ ¬ Expr a b)
  -- Non-constant, non-identity, monotone, contractive reflective `val`
  val_inX : ∀ a, InX a → InX (val a)
  val_X : val (join L (rem L)) = join L (rem L)
  val_nonconstant : ∃ a, InX a ∧ val a ≠ join L (rem L)
  val_nonidentity : ∃ a, InX a ∧ val a ≠ a
  val_monotone : ∀ a b, InX a → InX b → PartOf a b → PartOf (val a) (val b)
  val_contractive : ∀ a, InX a → PartOf (val a) a
  -- Exterior / internal complement boundary
  comp_X_exterior : ¬ InX (Comp (join L (rem L)))
  proper_part_comp_inX : ∀ a, InX a → a ≠ join L (rem L) → InX (Comp a)
  X_not_handle_comp_X : ¬ Handle (join L (rem L)) (Comp (join L (rem L)))
  L_not_handle_comp_L : ¬ Handle L (Comp L)
  expr_not_comp : ∀ a b, Expr a b → b ≠ Comp a
  -- Non-trivial mereological overlap witness (kills all 3 Expr/Abs-only ablation formulas)
  overlap_witness :
    ∃ s1 s2, InX s1 ∧ InX s2 ∧ ¬ PartOf s1 s2 ∧ ¬ PartOf s2 s1 ∧ meet s1 s2 ≠ bot
  -- Internal arithmetic operations inside `L`
  num : Nat → Obj
  num_inX : ∀ n, InX (num n)
  num_partOf_L : ∀ n, PartOf (num n) L
  num_ne_L : ∀ n, num n ≠ L
  num_inj : ∀ i j, num i = num j → i = j
  addOp : Obj → Obj → Obj
  mulOp : Obj → Obj → Obj
  add_hom : ∀ m n, addOp (num m) (num n) = num (m + n)
  mul_hom : ∀ m n, mulOp (num m) (num n) = num (m * n)
  -- Cantor-Tarski diagonal incompleteness structure
  embedSeq : (Nat → Bool) → Obj
  embedSeq_inX : ∀ f, InX (embedSeq f)
  embedSeq_inj : ∀ f g, embedSeq f = embedSeq g → f = g
  enumL : Nat → Obj
  L_countable_expr : ∀ a, Expr L a → ∃ n : Nat, enumL n = a

section Definitions

variable (sys : CantorBooleanTotalSystem)

/-- Derived top origin `derivedX := join L (rem L)` (NOT a primitive structure field). -/
def CantorBooleanTotalSystem.derivedX (s : CantorBooleanTotalSystem) : s.Obj :=
  s.join s.L (s.rem s.L)

/-- Mereological disjointness inside `InX`. -/
def Disjoint (a b : sys.Obj) : Prop :=
  sys.InX a ∧ sys.InX b ∧ sys.meet a b = sys.bot

/-- Directional Abstraction (`a → b`). -/
def Abs (a b : sys.Obj) : Prop :=
  sys.Expr a b ∧ ¬ sys.Expr b a

/-- Transitive closure of `Abs` (non-empty directed paths of arbitrary finite length ≥ 1). -/
inductive AbsPath : sys.Obj → sys.Obj → Prop where
  | single {a b : sys.Obj} : Abs sys a b → AbsPath a b
  | step {a b c : sys.Obj} : Abs sys a b → AbsPath b c → AbsPath a c

/-- Domain-scoped reality inside `InX`. -/
def IsRealInX (a : sys.Obj) : Prop :=
  sys.InX a ∧ ∀ u, ¬ Abs sys u a

/-- Falsification signal: some `u` directionally abstracts `a`. -/
def FalsifierS (a : sys.Obj) : Prop :=
  ∃ u, Abs sys u a

/-- Original 3-check local `Q` predicate. -/
def IsQ (a : sys.Obj) : Prop :=
  sys.val a = a ∧ ¬ sys.Handle a (sys.Comp a) ∧ Abs sys a sys.L

/-- Global total-system closure `IsTotalQ`: `IsQ` plus exterior complement boundary. -/
def IsTotalQ (a : sys.Obj) : Prop :=
  IsQ sys a ∧ ¬ sys.InX (sys.Comp a)

/-- Universal internal expression completeness (`IsCompleteInX`, distinct from `IsRealInX`). -/
def IsCompleteInX (a : sys.Obj) : Prop :=
  sys.InX a ∧ ∀ y, sys.InX y → y ≠ a → sys.Expr a y

/-- Derived operational non-annihilation survival: `a \ u ≠ bot`. -/
def SurvivesPartial (a u : sys.Obj) : Prop :=
  sys.InX a ∧ sys.InX u ∧ sys.remove a u ≠ sys.bot

/-- Derived operational intact survival: `a ≠ bot` and `a \ u = a`. -/
def SurvivesIntact (a u : sys.Obj) : Prop :=
  sys.InX a ∧ sys.InX u ∧ a ≠ sys.bot ∧ sys.remove a u = a

end Definitions

/-!
## Part 1 — Cantor Diagonalization, Countable/Computable Impossibility, & Derived Origin `derivedX`
-/

section CantorAndDerivedOrigin

/-- Helper: transport injectivity along a type equality. -/
theorem eq_rec_inj_v5 {α β : Type} (h : α = β) {a b : α}
    (hab : (h ▸ a) = (h ▸ b)) : a = b := by
  subst h
  exact hab

/-- Theorem 1 (Cantor Diagonalization on `InX`):
    No sequence `g : Nat → sys.Obj` can surject onto `InX`. -/
open Classical in
theorem cantor_no_surj_nat_to_inX (sys : CantorBooleanTotalSystem) (g : Nat → sys.Obj) :
    ∃ w, sys.InX w ∧ ∀ n : Nat, g n ≠ w := by
  let diag : Nat → Bool := fun n =>
    if h : ∃ f : Nat → Bool, sys.embedSeq f = g n then
      !(Classical.choose h n)
    else
      false
  refine ⟨sys.embedSeq diag, sys.embedSeq_inX diag, ?_⟩
  intro n heq
  have hex : ∃ f : Nat → Bool, sys.embedSeq f = g n := ⟨diag, heq.symm⟩
  have hdiag : diag n = !(Classical.choose hex n) := by
    dsimp only [diag]
    exact dif_pos hex
  have hf : Classical.choose hex = diag :=
    sys.embedSeq_inj _ _ ((Classical.choose_spec hex).trans heq)
  rw [hf] at hdiag
  cases hb : diag n <;> simp [hb] at hdiag

/-- Theorem 2 (Cantor-Tarski Diagonal Incompleteness of `L` inside `InX`):
    There exists an internal object `w ∈ InX` that countable `L` cannot express. -/
theorem cantor_diagonal_unexpressible_in_L (sys : CantorBooleanTotalSystem) :
    ∃ w, sys.InX w ∧ ¬ sys.Expr sys.L w := by
  match cantor_no_surj_nat_to_inX sys sys.enumL with
  | ⟨w, hw_inX, hw_not_enum⟩ =>
    refine ⟨w, hw_inX, ?_⟩
    intro hexpr
    match sys.L_countable_expr w hexpr with
    | ⟨n, hn⟩ => exact hw_not_enum n hn

/-- Theorem 3 (`no_countable_model_of_v5`):
    No `CantorBooleanTotalSystem` admits an injective map `sys.Obj → Nat`.
    Simultaneously eliminates ALL finite and countably infinite substrates. -/
open Classical in
theorem no_countable_model_of_v5 (sys : CantorBooleanTotalSystem) (g : sys.Obj → Nat) :
    ¬ (∀ a b, g a = g b → a = b) := by
  intro hinj
  let invG : Nat → sys.Obj := fun n =>
    if h : ∃ a : sys.Obj, g a = n then Classical.choose h else sys.bot
  match cantor_no_surj_nat_to_inX sys invG with
  | ⟨w, _, hnot⟩ =>
    have hex : ∃ a : sys.Obj, g a = g w := ⟨w, rfl⟩
    have hinv : invG (g w) = Classical.choose hex := by
      dsimp only [invG]
      exact dif_pos hex
    have heq : Classical.choose hex = w :=
      hinj _ _ (Classical.choose_spec hex)
    exact hnot (g w) (hinv.trans heq)

/-- Corollary: `Nat` cannot be `Obj` of a `CantorBooleanTotalSystem`. -/
theorem no_nat_model_of_v5 :
    ¬ ∃ (sys : CantorBooleanTotalSystem), sys.Obj = Nat := by
  intro ⟨sys, hEq⟩
  exact no_countable_model_of_v5 sys (fun a => hEq ▸ a) (fun _ _ h => eq_rec_inj_v5 hEq h)

/-- Injective encoding of `Option Nat` into `Nat`. -/
def optionNatToNat : Option Nat → Nat
  | none   => 0
  | some n => n + 1

theorem optionNatToNat_inj : ∀ a b, optionNatToNat a = optionNatToNat b → a = b := by
  intro a b h
  cases a <;> cases b <;> simp [optionNatToNat] at h ⊢
  exact h

/-- Corollary: `Option Nat` (Codex v0.4 Countermodel B variant) cannot be a v0.5 model. -/
theorem no_option_nat_model_of_v5 :
    ¬ ∃ (sys : CantorBooleanTotalSystem), sys.Obj = Option Nat := by
  intro ⟨sys, hEq⟩
  exact no_countable_model_of_v5 sys
    (fun a => optionNatToNat (hEq ▸ a))
    (fun _ _ h => eq_rec_inj_v5 hEq (optionNatToNat_inj _ _ h))

/-- Injective binary encoding of finite bitstrings `List Bool` into positive `Nat`. -/
def listBoolToNat : List Bool → Nat
  | []      => 1
  | b :: bs => 2 * listBoolToNat bs + (if b then 1 else 0)

theorem listBoolToNat_pos : ∀ l : List Bool, 0 < listBoolToNat l
  | []      => by decide
  | b :: bs => by
    have ih := listBoolToNat_pos bs
    cases b <;> simp [listBoolToNat] <;> omega

theorem listBoolToNat_inj : ∀ l1 l2 : List Bool, listBoolToNat l1 = listBoolToNat l2 → l1 = l2
  | [], [], _ => rfl
  | [], b :: bs, h => by
    have hp := listBoolToNat_pos bs
    cases b <;> simp [listBoolToNat] at h <;> omega
  | b :: bs, [], h => by
    have hp := listBoolToNat_pos bs
    cases b <;> simp [listBoolToNat] at h <;> omega
  | b1 :: bs1, b2 :: bs2, h => by
    cases b1 <;> cases b2 <;> simp [listBoolToNat] at h
    · have htail : listBoolToNat bs1 = listBoolToNat bs2 := by omega
      rw [listBoolToNat_inj bs1 bs2 htail]
    · omega
    · omega
    · have htail : listBoolToNat bs1 = listBoolToNat bs2 := by omega
      rw [listBoolToNat_inj bs1 bs2 htail]

/-- Corollary: `List Bool` (all finite binary strings / Turing tape encodings / PA syntax strings)
    cannot be `Obj` of a `CantorBooleanTotalSystem`. -/
theorem no_list_bool_model_of_v5 :
    ¬ ∃ (sys : CantorBooleanTotalSystem), sys.Obj = List Bool := by
  intro ⟨sys, hEq⟩
  exact no_countable_model_of_v5 sys
    (fun a => listBoolToNat (hEq ▸ a))
    (fun _ _ h => eq_rec_inj_v5 hEq (listBoolToNat_inj _ _ h))

/-- Corollary: No finite type `Fin n` can be `Obj` of a `CantorBooleanTotalSystem`. -/
theorem no_finite_model_of_v5 (n : Nat) :
    ¬ ∃ (sys : CantorBooleanTotalSystem), sys.Obj = Fin n := by
  intro ⟨sys, hEq⟩
  exact no_countable_model_of_v5 sys
    (fun a => (hEq ▸ a : Fin n).val)
    (fun _ _ h => eq_rec_inj_v5 hEq (Fin.ext h))

/-- Injective encoding of 2-bit circuits (`Bool × Bool`) into `Nat`. -/
def bit2ToNat : Bool × Bool → Nat
  | (false, false) => 0
  | (false, true)  => 1
  | (true, false)  => 2
  | (true, true)   => 3

theorem bit2ToNat_inj : ∀ a b, bit2ToNat a = bit2ToNat b → a = b := by
  intro ⟨a1, a2⟩ ⟨b1, b2⟩ h
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> simp [bit2ToNat] at h ⊢

/-- Corollary: No 2-bit circuit (`Bool × Bool`) can be a `CantorBooleanTotalSystem`. -/
theorem no_2bit_circuit_model_of_v5 :
    ¬ ∃ (sys : CantorBooleanTotalSystem), sys.Obj = (Bool × Bool) := by
  intro ⟨sys, hEq⟩
  exact no_countable_model_of_v5 sys
    (fun a => bit2ToNat (hEq ▸ a))
    (fun _ _ h => eq_rec_inj_v5 hEq (bit2ToNat_inj _ _ h))

/-- Injective encoding of `k`-bit combinational states (`Fin k → Bool`) into `Nat`. -/
def kBitToNat : (k : Nat) → (Fin k → Bool) → Nat
  | 0, _     => 0
  | k + 1, f =>
    kBitToNat k (fun i => f ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩) * 2 +
      (if f ⟨0, Nat.zero_lt_succ k⟩ then 1 else 0)

theorem kBitToNat_inj : ∀ (k : Nat) (f g : Fin k → Bool),
    kBitToNat k f = kBitToNat k g → f = g
  | 0, f, g, _ => by
    funext i
    exact False.elim (Nat.not_lt_zero i.val i.isLt)
  | k + 1, f, g, h => by
    simp only [kBitToNat] at h
    have h0 : f ⟨0, Nat.zero_lt_succ k⟩ = g ⟨0, Nat.zero_lt_succ k⟩ := by
      cases hf0 : f ⟨0, Nat.zero_lt_succ k⟩ <;> cases hg0 : g ⟨0, Nat.zero_lt_succ k⟩
      · rfl
      · rw [hf0, hg0] at h; simp at h; omega
      · rw [hf0, hg0] at h; simp at h; omega
      · rfl
    have htail_val :
        kBitToNat k (fun i => f ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩) =
        kBitToNat k (fun i => g ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩) := by
      rw [h0] at h
      omega
    have htail := kBitToNat_inj k _ _ htail_val
    funext ⟨idx, hlt⟩
    cases idx with
    | zero => exact h0
    | succ m =>
      have hm : m < k := Nat.lt_of_succ_lt_succ hlt
      exact congrFun htail ⟨m, hm⟩

/-- Corollary: No finite `k`-bit circuit (`Fin k → Bool`) can be a `CantorBooleanTotalSystem`. -/
theorem no_kbit_circuit_model_of_v5 (k : Nat) :
    ¬ ∃ (sys : CantorBooleanTotalSystem), sys.Obj = (Fin k → Bool) := by
  intro ⟨sys, hEq⟩
  exact no_countable_model_of_v5 sys
    (fun a => kBitToNat k (hEq ▸ a))
    (fun _ _ h => eq_rec_inj_v5 hEq (kBitToNat_inj k _ _ h))

/-! ### Deriving `derivedX`, Star-Root Elimination, Acyclicity, & Global Uniqueness -/

variable (sys : CantorBooleanTotalSystem)

theorem derivedX_inX : sys.InX sys.derivedX :=
  sys.join_inX sys.L (sys.rem sys.L) sys.L_inX (sys.rem_inX sys.L sys.L_inX)

theorem inX_partOf_derivedX {a : sys.Obj} (ha : sys.InX a) :
    sys.PartOf a sys.derivedX :=
  sys.join_rem_covers sys.L a sys.L_inX ha

/-- Invariance of `derivedX`: for EVERY `a ∈ InX`, `join a (rem a) = derivedX`.
    Thus `derivedX` is the canonical top of `(InX, PartOf)`, independent of the choice of `L`. -/
theorem join_rem_eq_derivedX {a : sys.Obj} (ha : sys.InX a) :
    sys.join a (sys.rem a) = sys.derivedX := by
  apply sys.partOf_antisymm
  · exact sys.join_rem_covers sys.L (sys.join a (sys.rem a)) sys.L_inX
      (sys.join_inX a (sys.rem a) ha (sys.rem_inX a ha))
  · exact sys.join_rem_covers a sys.derivedX ha (derivedX_inX sys)

/-- Theorem 4 (`total_abstracts_parts_derived` — Star-Root Fiat Eliminated):
    Every proper internal part `a ≠ derivedX` is directionally abstracted by `derivedX`. -/
theorem total_abstracts_parts_derived {a : sys.Obj} (ha : sys.InX a) (hne : a ≠ sys.derivedX) :
    Abs sys sys.derivedX a :=
  sys.proper_part_abstracted a sys.derivedX ha (derivedX_inX sys) (inX_partOf_derivedX sys ha) hne

/-- Theorem 5 (`L_ne_derivedX_thm` — Derived from Cantor Diagonalization):
    `L ≠ derivedX` is NOT an axiom; it follows from Cantor uncountability of `InX` vs
    countability of `L`'s expression scope. -/
theorem L_ne_derivedX_thm : sys.L ≠ sys.derivedX := by
  let g : Nat → sys.Obj := fun
    | 0     => sys.L
    | n + 1 => sys.enumL n
  match cantor_no_surj_nat_to_inX sys g with
  | ⟨w, hw_inX, hne⟩ =>
    have hw_ne_L : w ≠ sys.L := fun h => hne 0 h.symm
    have hw_not_expr : ¬ sys.Expr sys.L w := fun hexpr =>
      match sys.L_countable_expr w hexpr with
      | ⟨n, hn⟩ => hne (n + 1) hn
    intro hL
    have hpart : sys.PartOf w sys.L := by
      have hp := inX_partOf_derivedX sys hw_inX
      rw [← hL] at hp
      exact hp
    have habs := sys.proper_part_abstracted w sys.L hw_inX sys.L_inX hpart hw_ne_L
    exact hw_not_expr habs.1

/-- `derivedX` directionally abstracts `L` (derived theorem). -/
theorem derivedX_abstracts_L : Abs sys sys.derivedX sys.L :=
  total_abstracts_parts_derived sys sys.L_inX (L_ne_derivedX_thm sys)

/-- Strict irreflexivity, asymmetry, and transitivity of `Abs` (all derived from mereology!). -/
theorem abs_ne_v5 {a b : sys.Obj} (h : Abs sys a b) : a ≠ b := by
  intro heq
  subst heq
  exact sys.expr_irrefl _ h.1

theorem abs_asymm_v5 {a b : sys.Obj} (h : Abs sys a b) : ¬ Abs sys b a :=
  fun hba => h.2 hba.1

theorem abs_trans_derived {a b c : sys.Obj} (hab : Abs sys a b) (hbc : Abs sys b c) :
    Abs sys a c := by
  have ha_inX : sys.InX a := (sys.expr_inX a b hab.1).1
  have hc_inX : sys.InX c := (sys.expr_inX b c hbc.1).2
  have hba_part : sys.PartOf b a := sys.expr_implies_partOf a b hab.1
  have hcb_part : sys.PartOf c b := sys.expr_implies_partOf b c hbc.1
  have hca_part : sys.PartOf c a := sys.partOf_trans c b a hcb_part hba_part
  have hne : c ≠ a := by
    intro heq
    subst heq
    have hbc_eq : c = b := sys.partOf_antisymm c b hcb_part hba_part
    exact abs_ne_v5 sys hbc hbc_eq.symm
  exact sys.proper_part_abstracted c a hc_inX ha_inX hca_part hne

theorem no_cycle2_v5 (a b : sys.Obj) : ¬ (Abs sys a b ∧ Abs sys b a) :=
  fun ⟨hab, hba⟩ => abs_asymm_v5 sys hab hba

theorem no_cycle3_v5 (a b c : sys.Obj) : ¬ (Abs sys a b ∧ Abs sys b c ∧ Abs sys c a) :=
  fun ⟨hab, hbc, hca⟩ => abs_asymm_v5 sys (abs_trans_derived sys hab hbc) hca

theorem absPath_implies_abs_v5 {a b : sys.Obj} (hp : AbsPath sys a b) : Abs sys a b := by
  induction hp with
  | single h => exact h
  | step hab _ ih => exact abs_trans_derived sys hab ih

theorem no_abs_cycle_v5 (a : sys.Obj) : ¬ AbsPath sys a a :=
  fun hloop => abs_ne_v5 sys (absPath_implies_abs_v5 sys hloop) rfl

/-- Domain-scoped reality, global uniqueness, and `IsTotalQ` characterization. -/
theorem derivedX_isRealInX : IsRealInX sys sys.derivedX := by
  refine ⟨derivedX_inX sys, ?_⟩
  intro u hu
  have hu_inX : sys.InX u := (sys.expr_inX u sys.derivedX hu.1).1
  by_cases heq : u = sys.derivedX
  · exact abs_ne_v5 sys hu heq
  · exact abs_asymm_v5 sys (total_abstracts_parts_derived sys hu_inX heq) hu

theorem unique_real_inX_v5 {a : sys.Obj} (h : IsRealInX sys a) : a = sys.derivedX :=
  Classical.byContradiction (fun hne =>
    h.2 sys.derivedX (total_abstracts_parts_derived sys h.1 hne))

theorem isRealInX_iff_derivedX (a : sys.Obj) : IsRealInX sys a ↔ a = sys.derivedX :=
  ⟨unique_real_inX_v5 sys, fun heq => heq ▸ derivedX_isRealInX sys⟩

/-- Theorem 6 (`exists_unique_origin_derived` — Codex 8.5 Task D):
    Derives existence and uniqueness of the internal origin without declaring `X` as a field. -/
theorem exists_unique_origin_derived :
    ∃ x, sys.InX x ∧ IsRealInX sys x ∧ ∀ y, sys.InX y → IsRealInX sys y → y = x :=
  ⟨sys.derivedX, derivedX_inX sys, derivedX_isRealInX sys,
   fun _ _ hy => unique_real_inX_v5 sys hy⟩

theorem exterior_not_isRealInX_v5 {e : sys.Obj} (he : ¬ sys.InX e) : ¬ IsRealInX sys e :=
  fun h => he h.1

theorem isCompleteInX_iff_derivedX (a : sys.Obj) : IsCompleteInX sys a ↔ a = sys.derivedX := by
  constructor
  · intro ⟨ha_inX, hall⟩
    exact Classical.byContradiction (fun hne =>
      (total_abstracts_parts_derived sys ha_inX hne).2
        (hall sys.derivedX (derivedX_inX sys) (Ne.symm hne)))
  · intro heq
    subst heq
    exact ⟨derivedX_inX sys, fun y hy hne => (total_abstracts_parts_derived sys hy hne).1⟩

theorem derivedX_isQ : IsQ sys sys.derivedX :=
  ⟨sys.val_X, sys.X_not_handle_comp_X, derivedX_abstracts_L sys⟩

theorem derivedX_isTotalQ : IsTotalQ sys sys.derivedX :=
  ⟨derivedX_isQ sys, sys.comp_X_exterior⟩

/-- Theorem 7 (`isTotalQ_iff_derivedX`):
    Adding total-system exterior closure (`¬ InX (Comp a)`) yields an exact `↔` characterization
    of the derived top origin `derivedX`. -/
theorem isTotalQ_iff_derivedX (a : sys.Obj) : IsTotalQ sys a ↔ a = sys.derivedX := by
  constructor
  · intro ⟨⟨_, _, habs⟩, hcomp_ext⟩
    have ha_inX : sys.InX a := (sys.expr_inX a sys.L habs.1).1
    exact Classical.byContradiction (fun hne =>
      hcomp_ext (sys.proper_part_comp_inX a ha_inX hne))
  · intro heq
    subst heq
    exact derivedX_isTotalQ sys

/-- Non-degeneracy of reflective `val`: kills both constant `val` and identity `val`. -/
theorem const_val_fails_v5 (c : sys.Obj) : ¬ (∀ a, sys.InX a → sys.val a = c) := by
  intro hconst
  have hc : c = sys.derivedX := (hconst sys.derivedX (derivedX_inX sys)).symm.trans sys.val_X
  match sys.val_nonconstant with
  | ⟨a, ha_inX, hne⟩ => exact hne ((hconst a ha_inX).trans hc)

theorem id_val_fails_v5 : ¬ (∀ a, sys.InX a → sys.val a = a) := by
  intro hid
  match sys.val_nonidentity with
  | ⟨a, ha_inX, hne⟩ => exact hne (hid a ha_inX)

theorem val_bot_eq_bot : sys.val sys.bot = sys.bot :=
  sys.partOf_antisymm _ _
    (sys.val_contractive sys.bot sys.bot_inX)
    (sys.bot_le (sys.val sys.bot) (sys.val_inX sys.bot sys.bot_inX))

/-- Internal arithmetic consequences inside `L`. -/
theorem L_abstracts_num (n : Nat) : Abs sys sys.L (sys.num n) :=
  sys.proper_part_abstracted (sys.num n) sys.L (sys.num_inX n) sys.L_inX
    (sys.num_partOf_L n) (sys.num_ne_L n)

theorem L_infinite_expr_derived :
    ∃ codeL : Nat → sys.Obj, (∀ n, sys.Expr sys.L (codeL n)) ∧ (∀ i j, codeL i = codeL j → i = j) :=
  ⟨sys.num, fun n => (L_abstracts_num sys n).1, sys.num_inj⟩

theorem addOp_comm_on_num (m n : Nat) :
    sys.addOp (sys.num m) (sys.num n) = sys.addOp (sys.num n) (sys.num m) := by
  rw [sys.add_hom, sys.add_hom, Nat.add_comm]

theorem mulOp_comm_on_num (m n : Nat) :
    sys.mulOp (sys.num m) (sys.num n) = sys.mulOp (sys.num n) (sys.num m) := by
  rw [sys.mul_hom, sys.mul_hom, Nat.mul_comm]

end CantorAndDerivedOrigin

/-!
## Part 2 — Operational Ablation (`remove`), Refutation of All 3 Trivial Auto-Extensions,
## & Impossibility of Linear Orders (`ω + 2` Killed Unconditionally)
-/

section OperationalAblation

variable (sys : CantorBooleanTotalSystem)

theorem join_bot_left {a : sys.Obj} (ha : sys.InX a) :
    sys.join sys.bot a = a :=
  sys.partOf_antisymm _ _
    (sys.join_le sys.bot a a sys.bot_inX ha ha (sys.bot_le a ha) (sys.partOf_refl a))
    (sys.le_join_right sys.bot a sys.bot_inX ha)

theorem remove_disjoint_thm {a u : sys.Obj} (ha : sys.InX a) (hu : sys.InX u) :
    Disjoint sys (sys.remove a u) u :=
  ⟨sys.remove_inX a u ha hu, hu, sys.remove_disjoint a u ha hu⟩

theorem partOf_implies_remove_eq_bot {a u : sys.Obj} (ha : sys.InX a) (hu : sys.InX u)
    (hpart : sys.PartOf a u) : sys.remove a u = sys.bot := by
  have hr_inX : sys.InX (sys.remove a u) := sys.remove_inX a u ha hu
  have hr_le_u : sys.PartOf (sys.remove a u) u :=
    sys.partOf_trans _ a u (sys.remove_le a u ha hu) hpart
  have hr_le_meet : sys.PartOf (sys.remove a u) (sys.meet (sys.remove a u) u) :=
    sys.le_meet (sys.remove a u) u (sys.remove a u) hr_inX hu hr_inX (sys.partOf_refl _) hr_le_u
  rw [sys.remove_disjoint a u ha hu] at hr_le_meet
  exact sys.partOf_antisymm _ _ hr_le_meet (sys.bot_le _ hr_inX)

theorem proper_part_implies_remove_ne_bot {a u : sys.Obj} (ha : sys.InX a) (hu : sys.InX u)
    (hpart : sys.PartOf u a) (hne : u ≠ a) : sys.remove a u ≠ sys.bot := by
  intro hbot
  have hcov : sys.PartOf a (sys.join (sys.remove a u) u) := sys.remove_covers a u ha hu
  rw [hbot, join_bot_left sys hu] at hcov
  exact hne (sys.partOf_antisymm u a hpart hcov)

/-- Derived non-self-survival for `SurvivesPartial`. -/
theorem no_self_survival_partial (a : sys.Obj) : ¬ SurvivesPartial sys a a := by
  intro ⟨ha, _, hne⟩
  exact hne (partOf_implies_remove_eq_bot sys ha ha (sys.partOf_refl a))

/-- Derived asymmetric ablation dependence for `SurvivesPartial` from `Abs`. -/
theorem abs_implies_removal_dep_partial {u a : sys.Obj} (habs : Abs sys u a) :
    ¬ SurvivesPartial sys a u ∧ SurvivesPartial sys u a := by
  have hu_inX : sys.InX u := (sys.expr_inX u a habs.1).1
  have ha_inX : sys.InX a := (sys.expr_inX u a habs.1).2
  have hpart : sys.PartOf a u := sys.expr_implies_partOf u a habs.1
  have hne : a ≠ u := fun h => abs_ne_v5 sys habs h.symm
  constructor
  · intro ⟨_, _, hrem_ne⟩
    exact hrem_ne (partOf_implies_remove_eq_bot sys ha_inX hu_inX hpart)
  · exact ⟨hu_inX, ha_inX, proper_part_implies_remove_ne_bot sys hu_inX ha_inX hpart hne⟩

/-- Derived monotonicity of removal dependence for `SurvivesPartial`. -/
theorem dep_monotone_partOf_partial {a b c : sys.Obj}
    (ha : sys.InX a) (hb : sys.InX b) (hc : sys.InX c)
    (hdep : ¬ SurvivesPartial sys a b) (hbc : sys.PartOf b c) :
    ¬ SurvivesPartial sys a c := by
  have hrem_bot : sys.remove a b = sys.bot :=
    Classical.byContradiction (fun hne => hdep ⟨ha, hb, hne⟩)
  have hab : sys.PartOf a b := by
    have hcov := sys.remove_covers a b ha hb
    rw [hrem_bot, join_bot_left sys hb] at hcov
    exact hcov
  have hac : sys.PartOf a c := sys.partOf_trans a b c hab hbc
  intro ⟨_, _, hrem_c⟩
  exact hrem_c (partOf_implies_remove_eq_bot sys ha hc hac)

/-- Derived properties of `SurvivesIntact`. -/
theorem no_self_survival_intact (a : sys.Obj) : ¬ SurvivesIntact sys a a := by
  intro ⟨ha, _, hne, hrem⟩
  have hbot : sys.remove a a = sys.bot :=
    partOf_implies_remove_eq_bot sys ha ha (sys.partOf_refl a)
  exact hne (hrem.symm.trans hbot)

theorem abs_destroys_intact {u a : sys.Obj} (habs : Abs sys u a) :
    ¬ SurvivesIntact sys a u := by
  intro ⟨ha, hu, hne, hrem⟩
  have hpart : sys.PartOf a u := sys.expr_implies_partOf u a habs.1
  have hbot : sys.remove a u = sys.bot := partOf_implies_remove_eq_bot sys ha hu hpart
  exact hne (hrem.symm.trans hbot)

/-- Overlap destroys intact survival unconditionally. -/
theorem overlap_destroys_intact {a b : sys.Obj} (ha : sys.InX a) (hb : sys.InX b)
    (hndisj : sys.meet a b ≠ sys.bot) : ¬ SurvivesIntact sys a b := by
  intro ⟨_, _, _, hrem⟩
  have hdisj : sys.meet (sys.remove a b) b = sys.bot := sys.remove_disjoint a b ha hb
  rw [hrem] at hdisj
  exact hndisj hdisj

/-- Theorem 8A: Unconditionally refutes trivial formula #1 (`fun a u => ¬ Expr u a`). -/
theorem trivial_not_expr_fails_v5 :
    ¬ (∀ a u, SurvivesIntact sys a u ↔ ¬ sys.Expr u a) := by
  intro hiff
  match sys.overlap_witness with
  | ⟨s1, s2, hs1, hs2, hn12, _, hndisj⟩ =>
    have hnexpr : ¬ sys.Expr s2 s1 := fun hex => hn12 (sys.expr_implies_partOf s2 s1 hex)
    exact overlap_destroys_intact sys hs1 hs2 hndisj ((hiff s1 s2).mpr hnexpr)

/-- Theorem 8B: Unconditionally refutes trivial formula #2 (`fun a u => a ≠ u ∧ ¬ Expr u a`). -/
theorem trivial_neq_not_expr_fails_v5 :
    ¬ (∀ a u, SurvivesIntact sys a u ↔ a ≠ u ∧ ¬ sys.Expr u a) := by
  intro hiff
  match sys.overlap_witness with
  | ⟨s1, s2, hs1, hs2, hn12, _, hndisj⟩ =>
    have hne : s1 ≠ s2 := fun h => hn12 (h ▸ sys.partOf_refl s1)
    have hnexpr : ¬ sys.Expr s2 s1 := fun hex => hn12 (sys.expr_implies_partOf s2 s1 hex)
    exact overlap_destroys_intact sys hs1 hs2 hndisj ((hiff s1 s2).mpr ⟨hne, hnexpr⟩)

/-- Theorem 8C: Unconditionally refutes trivial formula #3 (`fun a u => a ≠ u ∧ ¬ Abs u a`). -/
theorem trivial_neq_not_abs_fails_v5 :
    ¬ (∀ a u, SurvivesIntact sys a u ↔ a ≠ u ∧ ¬ Abs sys u a) := by
  intro hiff
  match sys.overlap_witness with
  | ⟨s1, s2, hs1, hs2, hn12, _, hndisj⟩ =>
    have hne : s1 ≠ s2 := fun h => hn12 (h ▸ sys.partOf_refl s1)
    have hnabs : ¬ Abs sys s2 s1 := fun habs => hn12 (sys.expr_implies_partOf s2 s1 habs.1)
    exact overlap_destroys_intact sys hs1 hs2 hndisj ((hiff s1 s2).mpr ⟨hne, hnabs⟩)

/-- Theorem 9A (`no_linear_order_admits_remove` — Structure-Free Kill of `ω + 2` & All Chains):
    NO linearly ordered bounded lattice with `bot < L < top` can admit ANY subtraction operator
    `remove` satisfying `remove_le`, `remove_disjoint`, and `remove_covers`.
    Directly answers Codex v0.4 Section 8.3 Task B and eliminates Countermodel D (`ω + 2`)
    without relying on Cantor cardinality. -/
theorem no_linear_order_admits_remove
    {Obj : Type} (InX : Obj → Prop) (PartOf : Obj → Obj → Prop)
    (join meet remove : Obj → Obj → Obj) (bot L top : Obj)
    (partOf_refl : ∀ a, PartOf a a)
    (partOf_antisymm : ∀ a b, PartOf a b → PartOf b a → a = b)
    (bot_inX : InX bot) (L_inX : InX L) (top_inX : InX top)
    (bot_ne_L : bot ≠ L) (L_ne_top : L ≠ top)
    (bot_le : ∀ a, InX a → PartOf bot a) (L_le_top : PartOf L top)
    (le_join_right : ∀ a b, InX a → InX b → PartOf b (join a b))
    (join_le : ∀ a b c, InX a → InX b → InX c → PartOf a c → PartOf b c → PartOf (join a b) c)
    (le_meet : ∀ a b c, InX a → InX b → InX c → PartOf c a → PartOf c b → PartOf c (meet a b))
    (remove_inX : ∀ a u, InX a → InX u → InX (remove a u))
    (remove_disjoint : ∀ a u, InX a → InX u → meet (remove a u) u = bot)
    (remove_covers : ∀ a u, InX a → InX u → PartOf a (join (remove a u) u))
    (linear : ∀ a b, InX a → InX b → PartOf a b ∨ PartOf b a) :
    False := by
  let r := remove top L
  have hr_inX : InX r := remove_inX top L top_inX L_inX
  have hr_bot : r = bot := by
    match linear r L hr_inX L_inX with
    | Or.inl hrl =>
      have h1 : PartOf r (meet r L) := le_meet r L r hr_inX L_inX hr_inX (partOf_refl r) hrl
      rw [remove_disjoint top L top_inX L_inX] at h1
      exact partOf_antisymm r bot h1 (bot_le r hr_inX)
    | Or.inr hlr =>
      have h1 : PartOf L (meet r L) := le_meet r L L hr_inX L_inX L_inX hlr (partOf_refl L)
      rw [remove_disjoint top L top_inX L_inX] at h1
      exact False.elim (bot_ne_L (partOf_antisymm L bot h1 (bot_le L L_inX)).symm)
  have hcov : PartOf top (join r L) := remove_covers top L top_inX L_inX
  have hj : join bot L = L :=
    partOf_antisymm _ _
      (join_le bot L L bot_inX L_inX L_inX (bot_le L L_inX) (partOf_refl L))
      (le_join_right bot L bot_inX L_inX)
  rw [hr_bot, hj] at hcov
  exact L_ne_top (partOf_antisymm L top L_le_top hcov)

/-- Theorem 9B (`no_linear_order_admits_ablation`):
    No `CantorBooleanTotalSystem` can have a linearly ordered `InX`. -/
theorem no_linear_order_admits_ablation :
    ¬ (∀ a b, sys.InX a → sys.InX b → sys.PartOf a b ∨ sys.PartOf b a) := by
  intro hlin
  exact no_linear_order_admits_remove
    sys.InX sys.PartOf sys.join sys.meet sys.remove sys.bot sys.L sys.derivedX
    sys.partOf_refl sys.partOf_antisymm
    sys.bot_inX sys.L_inX (derivedX_inX sys)
    sys.bot_ne_L (L_ne_derivedX_thm sys)
    sys.bot_le (inX_partOf_derivedX sys sys.L_inX)
    sys.le_join_right sys.join_le sys.le_meet
    sys.remove_inX sys.remove_disjoint sys.remove_covers
    hlin

end OperationalAblation

/-!
## Part 3 — Constructive Uncountable Boolean Consistency Model (`v5BooleanModel`)
## (`FinCofinEven × PowersetOdd` Boolean Algebra)
-/

section BooleanConsistencyModel

/-- Bitwise encoding of finite (`code % 2 == 0`) and cofinite (`code % 2 == 1`) subsets of `Nat`. -/
def decodeEven (code : Nat) (n : Nat) : Prop :=
  if code % 2 == 0 then
    Nat.testBit (code / 2) n = true
  else
    Nat.testBit (code / 2) n = false

theorem decodeEven_zero (n : Nat) : decodeEven 0 n ↔ False := by
  unfold decodeEven
  simp [Nat.zero_testBit]

theorem decodeEven_one (n : Nat) : decodeEven 1 n ↔ True := by
  unfold decodeEven
  simp [Nat.zero_testBit]

theorem decodeEven_two_mul (m n : Nat) : decodeEven (2 * m) n ↔ Nat.testBit m n = true := by
  unfold decodeEven
  have hm : (2 * m) % 2 = 0 := by omega
  have hd : (2 * m) / 2 = m := by omega
  rw [hm, hd]
  simp

theorem decodeEven_two_mul_add_one (m n : Nat) :
    decodeEven (2 * m + 1) n ↔ Nat.testBit m n = false := by
  unfold decodeEven
  have hm : (2 * m + 1) % 2 = 1 := by omega
  have hd : (2 * m + 1) / 2 = m := by omega
  rw [hm, hd]
  simp

def negCode (c : Nat) : Nat :=
  if c % 2 == 0 then c + 1 else c - 1

theorem decodeEven_negCode (c n : Nat) : decodeEven (negCode c) n ↔ ¬ decodeEven c n := by
  unfold negCode decodeEven
  by_cases h0 : c % 2 = 0
  · have h1 : (c + 1) % 2 = 1 := by omega
    have hd : (c + 1) / 2 = c / 2 := by omega
    simp [h0, h1, hd]
  · have h1 : c % 2 = 1 := by omega
    have h2 : (c - 1) % 2 = 0 := by omega
    have hd : (c - 1) / 2 = c / 2 := by omega
    simp [h1, h2, hd]

def joinCode (c1 c2 : Nat) : Nat :=
  let m1 := c1 / 2
  let m2 := c2 / 2
  if c1 % 2 == 0 then
    if c2 % 2 == 0 then
      2 * (m1 ||| m2)
    else
      2 * (m2 ^^^ (m1 &&& m2)) + 1
  else
    if c2 % 2 == 0 then
      2 * (m1 ^^^ (m2 &&& m1)) + 1
    else
      2 * (m1 &&& m2) + 1

theorem decodeEven_joinCode (c1 c2 n : Nat) :
    decodeEven (joinCode c1 c2) n ↔ decodeEven c1 n ∨ decodeEven c2 n := by
  unfold joinCode
  by_cases h1 : c1 % 2 = 0 <;> by_cases h2 : c2 % 2 = 0
  · simp [h1, h2]
    rw [decodeEven_two_mul, Nat.testBit_or]
    unfold decodeEven
    simp [h1, h2]
    cases Nat.testBit (c1 / 2) n <;> cases Nat.testBit (c2 / 2) n <;> simp
  · have h2' : c2 % 2 = 1 := by omega
    simp [h1, h2']
    rw [decodeEven_two_mul_add_one, Nat.testBit_xor, Nat.testBit_and]
    unfold decodeEven
    simp [h1, h2']
    cases Nat.testBit (c1 / 2) n <;> cases Nat.testBit (c2 / 2) n <;> simp
  · have h1' : c1 % 2 = 1 := by omega
    simp [h1', h2]
    rw [decodeEven_two_mul_add_one, Nat.testBit_xor, Nat.testBit_and]
    unfold decodeEven
    simp [h1', h2]
    cases Nat.testBit (c1 / 2) n <;> cases Nat.testBit (c2 / 2) n <;> simp
  · have h1' : c1 % 2 = 1 := by omega
    have h2' : c2 % 2 = 1 := by omega
    simp [h1', h2']
    rw [decodeEven_two_mul_add_one, Nat.testBit_and]
    unfold decodeEven
    simp [h1', h2']
    cases Nat.testBit (c1 / 2) n <;> cases Nat.testBit (c2 / 2) n <;> simp

/-- Elements of the uncountable Boolean algebra `FinCofinEven × PowersetOdd`. -/
structure V5Set where
  evenP : Nat → Prop
  oddP  : Nat → Prop
  is_coded : ∃ c : Nat, ∀ n, evenP n ↔ decodeEven c n

theorem V5Set_ext {s t : V5Set}
    (he : ∀ n, s.evenP n ↔ t.evenP n)
    (ho : ∀ n, s.oddP n ↔ t.oddP n) : s = t := by
  cases s with
  | mk se so sc =>
    cases t with
    | mk te to tc =>
      have hse : se = te := funext (fun n => propext (he n))
      have hso : so = to := funext (fun n => propext (ho n))
      subst hse
      subst hso
      rfl

def topSet : V5Set where
  evenP := decodeEven 1
  oddP  := fun _ => True
  is_coded := ⟨1, fun _ => Iff.rfl⟩

def logicSet : V5Set where
  evenP := decodeEven 1
  oddP  := fun _ => False
  is_coded := ⟨1, fun _ => Iff.rfl⟩

def botSet : V5Set where
  evenP := decodeEven 0
  oddP  := fun _ => False
  is_coded := ⟨0, fun _ => Iff.rfl⟩

def v5NegSet (s : V5Set) : V5Set where
  evenP := fun n => ¬ s.evenP n
  oddP  := fun n => ¬ s.oddP n
  is_coded :=
    match s.is_coded with
    | ⟨c, hc⟩ =>
      ⟨negCode c, fun n =>
        ⟨fun hns => (decodeEven_negCode c n).mpr (fun hdc => hns ((hc n).mpr hdc)),
         fun hdn hs => (decodeEven_negCode c n).mp hdn ((hc n).mp hs)⟩⟩

def v5JoinSet (s t : V5Set) : V5Set where
  evenP := fun n => s.evenP n ∨ t.evenP n
  oddP  := fun n => s.oddP n ∨ t.oddP n
  is_coded :=
    match s.is_coded, t.is_coded with
    | ⟨c1, hc1⟩, ⟨c2, hc2⟩ =>
      ⟨joinCode c1 c2, fun n =>
        ⟨fun h => (decodeEven_joinCode c1 c2 n).mpr (match h with
           | Or.inl hs => Or.inl ((hc1 n).mp hs)
           | Or.inr ht => Or.inr ((hc2 n).mp ht)),
         fun h => match (decodeEven_joinCode c1 c2 n).mp h with
           | Or.inl h1 => Or.inl ((hc1 n).mpr h1)
           | Or.inr h2 => Or.inr ((hc2 n).mpr h2)⟩⟩

def v5MeetSet (s t : V5Set) : V5Set where
  evenP := fun n => s.evenP n ∧ t.evenP n
  oddP  := fun n => s.oddP n ∧ t.oddP n
  is_coded :=
    match s.is_coded, t.is_coded with
    | ⟨c1, hc1⟩, ⟨c2, hc2⟩ =>
      ⟨negCode (joinCode (negCode c1) (negCode c2)), fun n => by
        rw [decodeEven_negCode, decodeEven_joinCode, decodeEven_negCode, decodeEven_negCode]
        constructor
        · intro ⟨hs, ht⟩ hor
          match hor with
          | Or.inl h1 => exact h1 ((hc1 n).mp hs)
          | Or.inr h2 => exact h2 ((hc2 n).mp ht)
        · intro hnor
          exact ⟨(hc1 n).mpr (Classical.byContradiction (fun h1 => hnor (Or.inl h1))),
                 (hc2 n).mpr (Classical.byContradiction (fun h2 => hnor (Or.inr h2)))⟩⟩

def v5RemoveSet (s t : V5Set) : V5Set :=
  v5MeetSet s (v5NegSet t)

def v5ValSet (s : V5Set) : V5Set where
  evenP := s.evenP
  oddP  := fun n => s.oddP n ∧ s.oddP (n + 1)
  is_coded := s.is_coded

def v5NumSet (n : Nat) : V5Set where
  evenP := fun k => k = n
  oddP  := fun _ => False
  is_coded :=
    ⟨2 * (2 ^ n), fun k => by
      rw [decodeEven_two_mul]
      simp [Nat.testBit_two_pow, eq_comm]⟩

def oddZeroSet : V5Set where
  evenP := fun _ => False
  oddP  := fun n => n = 0
  is_coded := ⟨0, fun n => (decodeEven_zero n).symm⟩

def overlapS1Set : V5Set where
  evenP := fun _ => False
  oddP  := fun n => n = 3 ∨ n = 5
  is_coded := ⟨0, fun n => (decodeEven_zero n).symm⟩

def overlapS2Set : V5Set where
  evenP := fun _ => False
  oddP  := fun n => n = 5 ∨ n = 7
  is_coded := ⟨0, fun n => (decodeEven_zero n).symm⟩

/-- Intermediate bridge set `B` (`AllEvens`, `oddP n := 1 ≤ n`) witnessing local `IsQ`
    that fails `IsTotalQ` and `IsRealInX` even under non-identity contractive `v5Val`. -/
def bridgeSet : V5Set where
  evenP := decodeEven 1
  oddP  := fun n => 1 ≤ n
  is_coded := ⟨1, fun _ => Iff.rfl⟩

abbrev V5Obj := Option V5Set

def v5InX : V5Obj → Prop
  | some _ => True
  | none   => False

def v5PartOf : V5Obj → V5Obj → Prop
  | some s, some t => (∀ n, s.evenP n → t.evenP n) ∧ (∀ n, s.oddP n → t.oddP n)
  | none,   none   => True
  | _,      _      => False

def v5Join : V5Obj → V5Obj → V5Obj
  | some s, some t => some (v5JoinSet s t)
  | _,      _      => none

def v5Meet : V5Obj → V5Obj → V5Obj
  | some s, some t => some (v5MeetSet s t)
  | _,      _      => none

def v5Rem : V5Obj → V5Obj
  | some s => some (v5NegSet s)
  | none   => none

def v5Remove : V5Obj → V5Obj → V5Obj
  | some s, some t => some (v5RemoveSet s t)
  | _,      _      => none

def v5Expr : V5Obj → V5Obj → Prop
  | some t, some s => v5PartOf (some s) (some t) ∧ some s ≠ some t
  | _,      _      => False

def v5Handle (a b : V5Obj) : Prop :=
  v5InX a ∧ v5InX b ∧ v5PartOf b a

def v5Val : V5Obj → V5Obj
  | some s => some (v5ValSet s)
  | none   => none

open Classical in
noncomputable def v5Comp : V5Obj → V5Obj
  | some s => if s = topSet then none else some (v5NegSet s)
  | none   => none

def v5Num (n : Nat) : V5Obj :=
  some (v5NumSet n)

theorem v5Num_inj (i j : Nat) (h : v5Num i = v5Num j) : i = j := by
  have hs : v5NumSet i = v5NumSet j := Option.some.inj h
  have he : (v5NumSet i).evenP i = (v5NumSet j).evenP i := congrArg (fun s => s.evenP i) hs
  have hi : (v5NumSet i).evenP i := rfl
  rw [he] at hi
  exact hi

open Classical in
noncomputable def v5AddOp (a b : V5Obj) : V5Obj :=
  if h : ∃ m n : Nat, a = v5Num m ∧ b = v5Num n then
    let m := Classical.choose h
    let hm := Classical.choose_spec h
    let n := Classical.choose hm
    v5Num (m + n)
  else
    some botSet

open Classical in
noncomputable def v5MulOp (a b : V5Obj) : V5Obj :=
  if h : ∃ m n : Nat, a = v5Num m ∧ b = v5Num n then
    let m := Classical.choose h
    let hm := Classical.choose_spec h
    let n := Classical.choose hm
    v5Num (m * n)
  else
    some botSet

def v5EmbedSeq (f : Nat → Bool) : V5Obj :=
  some ⟨fun _ => False, fun n => f n = true, ⟨0, fun n => (decodeEven_zero n).symm⟩⟩

def v5EnumL (c : Nat) : V5Obj :=
  some ⟨decodeEven c, fun _ => False, ⟨c, fun _ => Iff.rfl⟩⟩

theorem v5Join_logic_rem : v5Join (some logicSet) (v5Rem (some logicSet)) = some topSet := by
  apply congrArg some
  apply V5Set_ext
  · intro n
    show decodeEven 1 n ∨ ¬ decodeEven 1 n ↔ decodeEven 1 n
    rw [decodeEven_one]
    simp
  · intro n
    show False ∨ ¬ False ↔ True
    simp

theorem v5Boolean_partOf_antisymm (a b : V5Obj)
    (hab : v5PartOf a b) (hba : v5PartOf b a) : a = b := by
  cases a with
  | none =>
    cases b with
    | none => rfl
    | some _ => exact False.elim hab
  | some s =>
    cases b with
    | none => exact False.elim hab
    | some t =>
      apply congrArg some
      exact V5Set_ext (fun n => ⟨hab.1 n, hba.1 n⟩) (fun n => ⟨hab.2 n, hba.2 n⟩)

/-- Theorem 10 (`v5BooleanModel` — Constructive Uncountable Boolean Consistency Model):
    Proves `CantorBooleanTotalSystem` is 100% consistent relative to Lean 4 Core. -/
noncomputable def v5BooleanModel : CantorBooleanTotalSystem where
  Obj := V5Obj
  InX := v5InX
  L := some logicSet
  bot := some botSet
  PartOf := v5PartOf
  partOf_refl := by
    intro a
    cases a with
    | none => trivial
    | some s => exact ⟨fun _ h => h, fun _ h => h⟩
  partOf_antisymm := v5Boolean_partOf_antisymm
  partOf_trans := by
    intro a b c hab hbc
    cases a <;> cases b <;> cases c <;> simp [v5PartOf] at hab hbc ⊢
    exact ⟨fun n h => hbc.1 n (hab.1 n h), fun n h => hbc.2 n (hab.2 n h)⟩
  L_inX := trivial
  bot_inX := trivial
  bot_ne_L := by
    intro h
    have hs : botSet = logicSet := Option.some.inj h
    have he : botSet.evenP 0 = logicSet.evenP 0 := congrArg (fun s => s.evenP 0) hs
    have h1 : logicSet.evenP 0 := (decodeEven_one 0).mpr trivial
    rw [← he] at h1
    exact (decodeEven_zero 0).mp h1
  bot_le := by
    intro a ha
    cases a with
    | none => exact False.elim ha
    | some s => exact ⟨fun n h => False.elim ((decodeEven_zero n).mp h), fun _ h => False.elim h⟩
  join := v5Join
  meet := v5Meet
  join_inX := by
    intro a b ha hb
    cases a <;> cases b <;> simp [v5InX, v5Join] at ha hb ⊢
  le_join_left := by
    intro a b ha hb
    cases a <;> cases b <;> simp [v5InX] at ha hb
    exact ⟨fun _ h => Or.inl h, fun _ h => Or.inl h⟩
  le_join_right := by
    intro a b ha hb
    cases a <;> cases b <;> simp [v5InX] at ha hb
    exact ⟨fun _ h => Or.inr h, fun _ h => Or.inr h⟩
  join_le := by
    intro a b c ha hb hc hac hbc
    cases a <;> cases b <;> cases c <;> simp [v5InX] at ha hb hc
    exact ⟨fun n h => match h with | Or.inl h1 => hac.1 n h1 | Or.inr h2 => hbc.1 n h2,
           fun n h => match h with | Or.inl h1 => hac.2 n h1 | Or.inr h2 => hbc.2 n h2⟩
  meet_inX := by
    intro a b ha hb
    cases a <;> cases b <;> simp [v5InX, v5Meet] at ha hb ⊢
  meet_le_left := by
    intro a b ha hb
    cases a <;> cases b <;> simp [v5InX] at ha hb
    exact ⟨fun _ h => h.1, fun _ h => h.1⟩
  meet_le_right := by
    intro a b ha hb
    cases a <;> cases b <;> simp [v5InX] at ha hb
    exact ⟨fun _ h => h.2, fun _ h => h.2⟩
  le_meet := by
    intro a b c ha hb hc hca hcb
    cases a <;> cases b <;> cases c <;> simp [v5InX] at ha hb hc
    exact ⟨fun n h => ⟨hca.1 n h, hcb.1 n h⟩, fun n h => ⟨hca.2 n h, hcb.2 n h⟩⟩
  rem := v5Rem
  rem_inX := by
    intro a ha
    cases a <;> simp [v5InX, v5Rem] at ha ⊢
  join_rem_covers := by
    intro a c ha hc
    cases a with
    | none => exact False.elim ha
    | some s =>
      cases c with
      | none => exact False.elim hc
      | some _ =>
        refine ⟨fun n _ => ?_, fun n _ => ?_⟩
        · by_cases h : s.evenP n
          · exact Or.inl h
          · exact Or.inr h
        · by_cases h : s.oddP n
          · exact Or.inl h
          · exact Or.inr h
  remove := v5Remove
  remove_inX := by
    intro a u ha hu
    cases a <;> cases u <;> simp [v5InX, v5Remove] at ha hu ⊢
  remove_le := by
    intro a u ha hu
    cases a <;> cases u <;> simp [v5InX] at ha hu
    exact ⟨fun _ h => h.1, fun _ h => h.1⟩
  remove_disjoint := by
    intro a u ha hu
    cases a <;> cases u <;> simp [v5InX] at ha hu
    apply congrArg some
    apply V5Set_ext
    · intro n
      constructor
      · intro ⟨⟨_, hnt⟩, ht⟩; exact (decodeEven_zero n).mpr (hnt ht)
      · intro h; exact False.elim ((decodeEven_zero n).mp h)
    · intro n
      constructor
      · intro ⟨⟨_, hnt⟩, ht⟩; exact hnt ht
      · intro h; exact False.elim h
  remove_covers := by
    intro a u ha hu
    cases a with
    | none => exact False.elim ha
    | some _ =>
      cases u with
      | none => exact False.elim hu
      | some t =>
        refine ⟨fun n h => ?_, fun n h => ?_⟩
        · by_cases ht : t.evenP n
          · exact Or.inr ht
          · exact Or.inl ⟨h, ht⟩
        · by_cases ht : t.oddP n
          · exact Or.inr ht
          · exact Or.inl ⟨h, ht⟩
  Expr := v5Expr
  Handle := v5Handle
  val := v5Val
  Comp := v5Comp
  expr_inX := by
    intro a b h
    cases a <;> cases b <;> simp [v5Expr, v5InX] at h ⊢
  expr_irrefl := by
    intro a h
    cases a with
    | none => exact h
    | some _ => exact h.2 rfl
  expr_implies_partOf := by
    intro a b h
    cases a <;> cases b <;> simp [v5Expr] at h
    exact h.1
  proper_part_abstracted := by
    intro a b ha hb hpart hne
    cases a <;> cases b <;> simp [v5InX] at ha hb
    refine ⟨⟨hpart, hne⟩, ?_⟩
    intro hrev
    exact hne (v5Boolean_partOf_antisymm _ _ hpart hrev.1)
  val_inX := by
    intro a ha
    cases a <;> simp [v5InX, v5Val] at ha ⊢
  val_X := by
    rw [v5Join_logic_rem]
    apply congrArg some
    apply V5Set_ext
    · intro _; exact Iff.rfl
    · intro _; simp [v5ValSet, topSet]
  val_nonconstant := by
    refine ⟨some logicSet, trivial, ?_⟩
    rw [v5Join_logic_rem]
    intro h
    have hs : v5ValSet logicSet = topSet := Option.some.inj h
    have ho : (v5ValSet logicSet).oddP 0 = topSet.oddP 0 := congrArg (fun s => s.oddP 0) hs
    have ht : topSet.oddP 0 := trivial
    rw [← ho] at ht
    exact ht.1
  val_nonidentity := by
    refine ⟨some oddZeroSet, trivial, ?_⟩
    intro h
    have hs : v5ValSet oddZeroSet = oddZeroSet := Option.some.inj h
    have ho : (v5ValSet oddZeroSet).oddP 0 = oddZeroSet.oddP 0 := congrArg (fun s => s.oddP 0) hs
    have h0 : oddZeroSet.oddP 0 := rfl
    rw [← ho] at h0
    have h1 : 1 = 0 := h0.2
    omega
  val_monotone := by
    intro a b ha hb hpart
    cases a <;> cases b <;> simp [v5InX] at ha hb
    exact ⟨hpart.1, fun n ⟨h1, h2⟩ => ⟨hpart.2 n h1, hpart.2 (n + 1) h2⟩⟩
  val_contractive := by
    intro a ha
    cases a <;> simp [v5InX] at ha
    exact ⟨fun _ h => h, fun _ h => h.1⟩
  comp_X_exterior := by
    rw [v5Join_logic_rem]
    unfold v5Comp
    simp [v5InX]
  proper_part_comp_inX := by
    intro a ha hne
    rw [v5Join_logic_rem] at hne
    cases a with
    | none => exact False.elim ha
    | some s =>
      have hs : s ≠ topSet := fun h => hne (congrArg some h)
      unfold v5Comp
      simp [hs, v5InX]
  X_not_handle_comp_X := by
    rw [v5Join_logic_rem]
    unfold v5Handle v5Comp
    simp [v5InX]
  L_not_handle_comp_L := by
    have hne : logicSet ≠ topSet := by
      intro h
      have ho : logicSet.oddP 0 = topSet.oddP 0 := congrArg (fun s => s.oddP 0) h
      have ht : topSet.oddP 0 := trivial
      rw [← ho] at ht
      exact ht
    unfold v5Handle v5Comp
    simp only [hne, ↓reduceIte]
    intro ⟨_, _, hpart⟩
    exact hpart.2 0 (fun h => h)
  expr_not_comp := by
    intro a b hex hcomp
    cases a with
    | none => exact hex
    | some t =>
      cases b with
      | none => exact hex
      | some s =>
        unfold v5Comp at hcomp
        by_cases ht : t = topSet
        · simp [ht] at hcomp
        · simp only [ht, ↓reduceIte] at hcomp
          have hs : s = v5NegSet t := Option.some.inj hcomp
          have hsub : v5PartOf (some (v5NegSet t)) (some t) := hs ▸ hex.1
          apply ht
          apply V5Set_ext
          · intro n
            show t.evenP n ↔ decodeEven 1 n
            rw [decodeEven_one]
            refine ⟨fun _ => trivial, fun _ => ?_⟩
            by_cases hte : t.evenP n
            · exact hte
            · exact hsub.1 n hte
          · intro n
            refine ⟨fun _ => trivial, fun _ => ?_⟩
            by_cases hto : t.oddP n
            · exact hto
            · exact hsub.2 n hto
  overlap_witness := by
    refine ⟨some overlapS1Set, some overlapS2Set, trivial, trivial, ?_, ?_, ?_⟩
    · intro h
      have h3 : (3 : Nat) = 5 ∨ (3 : Nat) = 7 := h.2 3 (Or.inl rfl)
      omega
    · intro h
      have h7 : (7 : Nat) = 3 ∨ (7 : Nat) = 5 := h.2 7 (Or.inr rfl)
      omega
    · intro h
      have hs : v5MeetSet overlapS1Set overlapS2Set = botSet := Option.some.inj h
      have ho : (v5MeetSet overlapS1Set overlapS2Set).oddP 5 = botSet.oddP 5 :=
        congrArg (fun s => s.oddP 5) hs
      have h5 : (v5MeetSet overlapS1Set overlapS2Set).oddP 5 := ⟨Or.inr rfl, Or.inl rfl⟩
      rw [ho] at h5
      exact h5
  num := v5Num
  num_inX := fun _ => trivial
  num_partOf_L := fun _ => ⟨fun n _ => (decodeEven_one n).mpr trivial, fun _ h => False.elim h⟩
  num_ne_L := by
    intro n h
    have hs : v5NumSet n = logicSet := Option.some.inj h
    have he : (v5NumSet n).evenP (n + 1) = logicSet.evenP (n + 1) :=
      congrArg (fun s => s.evenP (n + 1)) hs
    have h1 : logicSet.evenP (n + 1) := (decodeEven_one (n + 1)).mpr trivial
    rw [← he] at h1
    have h2 : n + 1 = n := h1
    omega
  num_inj := v5Num_inj
  addOp := v5AddOp
  mulOp := v5MulOp
  add_hom := by
    intro m n
    unfold v5AddOp
    have hex : ∃ m' n' : Nat, v5Num m = v5Num m' ∧ v5Num n = v5Num n' := ⟨m, n, rfl, rfl⟩
    rw [dif_pos hex]
    have hm_spec := Classical.choose_spec hex
    have hn_spec := Classical.choose_spec hm_spec
    have hm : Classical.choose hex = m := (v5Num_inj _ _ hn_spec.1).symm
    have hn : Classical.choose hm_spec = n := (v5Num_inj _ _ hn_spec.2).symm
    exact congrArg v5Num (by rw [hm, hn])
  mul_hom := by
    intro m n
    unfold v5MulOp
    have hex : ∃ m' n' : Nat, v5Num m = v5Num m' ∧ v5Num n = v5Num n' := ⟨m, n, rfl, rfl⟩
    rw [dif_pos hex]
    have hm_spec := Classical.choose_spec hex
    have hn_spec := Classical.choose_spec hm_spec
    have hm : Classical.choose hex = m := (v5Num_inj _ _ hn_spec.1).symm
    have hn : Classical.choose hm_spec = n := (v5Num_inj _ _ hn_spec.2).symm
    exact congrArg v5Num (by rw [hm, hn])
  embedSeq := v5EmbedSeq
  embedSeq_inX := fun _ => trivial
  embedSeq_inj := by
    intro f g h
    have hs := Option.some.inj h
    funext n
    have ho : (f n = true) = (g n = true) := congrArg (fun s => s.oddP n) hs
    cases hf : f n <;> cases hg : g n
    · rfl
    · rw [hf, hg] at ho
      have ht : false = true := ho.mpr rfl
      cases ht
    · rw [hf, hg] at ho
      have ht : false = true := ho.mp rfl
      cases ht
    · rfl
  enumL := v5EnumL
  L_countable_expr := by
    intro a hexpr
    cases a with
    | none => exact False.elim hexpr
    | some s =>
      match s.is_coded with
      | ⟨c, hc⟩ =>
        refine ⟨c, ?_⟩
        apply congrArg some
        apply V5Set_ext
        · intro n; exact (hc n).symm
        · intro n
          exact ⟨fun h => False.elim h, fun hs => hexpr.1.2 n hs⟩

theorem v5BooleanModel_derivedX_eq : v5BooleanModel.derivedX = some topSet :=
  v5Join_logic_rem

/-- Honest witness: even with non-constant, non-identity contractive `val`, a local intermediate
    part `B` can satisfy `IsQ B` while failing `IsTotalQ B` and `IsRealInX B`. -/
theorem intermediate_part_can_be_local_isQ :
    IsQ v5BooleanModel (some bridgeSet) ∧
    ¬ IsTotalQ v5BooleanModel (some bridgeSet) ∧
    FalsifierS v5BooleanModel (some bridgeSet) ∧
    ¬ IsRealInX v5BooleanModel (some bridgeSet) := by
  have hB_ne_top : bridgeSet ≠ topSet := by
    intro h
    have ho : bridgeSet.oddP 0 = topSet.oddP 0 := congrArg (fun s => s.oddP 0) h
    have ht : topSet.oddP 0 := trivial
    rw [← ho] at ht
    have h0 : 1 ≤ 0 := ht
    omega
  have hval : v5BooleanModel.val (some bridgeSet) = some bridgeSet := by
    apply congrArg some
    apply V5Set_ext
    · intro _; exact Iff.rfl
    · intro n
      show (1 ≤ n ∧ 1 ≤ n + 1) ↔ 1 ≤ n
      exact ⟨fun h => h.1, fun h => ⟨h, by omega⟩⟩
  have hnhandle : ¬ v5BooleanModel.Handle (some bridgeSet) (v5BooleanModel.Comp (some bridgeSet)) := by
    change ¬ v5Handle (some bridgeSet) (v5Comp (some bridgeSet))
    unfold v5Handle v5Comp
    simp only [hB_ne_top, ↓reduceIte]
    intro ⟨_, _, hpart⟩
    have hnot : ¬ bridgeSet.oddP 0 := by show ¬ (1 ≤ 0); omega
    have h0 : 1 ≤ 0 := hpart.2 0 hnot
    omega
  have habs : Abs v5BooleanModel (some bridgeSet) v5BooleanModel.L := by
    have hne : (some logicSet : V5Obj) ≠ some bridgeSet := by
      intro h
      have hs : logicSet = bridgeSet := Option.some.inj h
      have ho : logicSet.oddP 1 = bridgeSet.oddP 1 := congrArg (fun s => s.oddP 1) hs
      have h1 : bridgeSet.oddP 1 := by show 1 ≤ 1; omega
      rw [← ho] at h1
      exact h1
    exact v5BooleanModel.proper_part_abstracted (some logicSet) (some bridgeSet) trivial trivial
      ⟨fun _ h => h, fun _ h => False.elim h⟩ hne
  have hQ : IsQ v5BooleanModel (some bridgeSet) := ⟨hval, hnhandle, habs⟩
  have hnotTotal : ¬ IsTotalQ v5BooleanModel (some bridgeSet) := by
    intro htot
    have heq := (isTotalQ_iff_derivedX v5BooleanModel (some bridgeSet)).mp htot
    rw [v5BooleanModel_derivedX_eq] at heq
    exact hB_ne_top (Option.some.inj heq)
  have hB_ne_X : (some bridgeSet : V5Obj) ≠ v5BooleanModel.derivedX := by
    rw [v5BooleanModel_derivedX_eq]
    intro h
    exact hB_ne_top (Option.some.inj h)
  have hS : FalsifierS v5BooleanModel (some bridgeSet) :=
    ⟨v5BooleanModel.derivedX, total_abstracts_parts_derived v5BooleanModel trivial hB_ne_X⟩
  have hnotReal : ¬ IsRealInX v5BooleanModel (some bridgeSet) := by
    intro hr
    match hS with
    | ⟨u, hu⟩ => exact hr.2 u hu
  exact ⟨hQ, hnotTotal, hS, hnotReal⟩

end BooleanConsistencyModel

/-!
## Part 4 — Goal 2: The 4-Theorem Bulletproof Verdict (`Q` vs. `P_total`, Zero Fiat Smuggling)
-/

section Goal2_TheoremA_IsomorphismBarrier

/-- Full structure-preserving isomorphism between two `CantorBooleanTotalSystem` instances. -/
structure SystemIsoV5 (s1 s2 : CantorBooleanTotalSystem) where
  toFun : s1.Obj → s2.Obj
  invFun : s2.Obj → s1.Obj
  left_inv : ∀ a, invFun (toFun a) = a
  right_inv : ∀ b, toFun (invFun b) = b
  map_InX : ∀ a, s1.InX a ↔ s2.InX (toFun a)
  map_PartOf : ∀ a b, s1.PartOf a b ↔ s2.PartOf (toFun a) (toFun b)
  map_join : ∀ a b, toFun (s1.join a b) = s2.join (toFun a) (toFun b)
  map_meet : ∀ a b, toFun (s1.meet a b) = s2.meet (toFun a) (toFun b)
  map_rem : ∀ a, toFun (s1.rem a) = s2.rem (toFun a)
  map_remove : ∀ a u, toFun (s1.remove a u) = s2.remove (toFun a) (toFun u)
  map_Expr : ∀ a b, s1.Expr a b ↔ s2.Expr (toFun a) (toFun b)
  map_Handle : ∀ a b, s1.Handle a b ↔ s2.Handle (toFun a) (toFun b)
  map_val : ∀ a, toFun (s1.val a) = s2.val (toFun a)
  map_Comp : ∀ a, toFun (s1.Comp a) = s2.Comp (toFun a)
  map_L : toFun s1.L = s2.L
  map_bot : toFun s1.bot = s2.bot
  map_num : ∀ n, toFun (s1.num n) = s2.num n
  map_addOp : ∀ a b, toFun (s1.addOp a b) = s2.addOp (toFun a) (toFun b)
  map_mulOp : ∀ a b, toFun (s1.mulOp a b) = s2.mulOp (toFun a) (toFun b)
  map_embedSeq : ∀ f, toFun (s1.embedSeq f) = s2.embedSeq f
  map_enumL : ∀ n, toFun (s1.enumL n) = s2.enumL n

theorem v5_iso_inj {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2)
    {a b : s1.Obj} (h : e.toFun a = e.toFun b) : a = b := by
  have h' := congrArg e.invFun h
  rw [e.left_inv, e.left_inv] at h'
  exact h'

theorem v5_iso_map_derivedX {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2) :
    e.toFun s1.derivedX = s2.derivedX := by
  unfold CantorBooleanTotalSystem.derivedX
  rw [e.map_join, e.map_rem, e.map_L]

theorem v5_iso_preserves_Abs {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2)
    (a b : s1.Obj) : Abs s1 a b ↔ Abs s2 (e.toFun a) (e.toFun b) := by
  unfold Abs
  rw [e.map_Expr a b, e.map_Expr b a]

theorem v5_iso_preserves_FalsifierS {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2)
    (a : s1.Obj) : FalsifierS s1 a ↔ FalsifierS s2 (e.toFun a) := by
  constructor
  · intro ⟨u, hu⟩
    exact ⟨e.toFun u, (v5_iso_preserves_Abs e u a).mp hu⟩
  · intro ⟨v, hv⟩
    refine ⟨e.invFun v, (v5_iso_preserves_Abs e (e.invFun v) a).mpr ?_⟩
    rw [e.right_inv v]
    exact hv

theorem v5_iso_preserves_IsRealInX {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2)
    (a : s1.Obj) : IsRealInX s1 a ↔ IsRealInX s2 (e.toFun a) := by
  constructor
  · intro ⟨hin, hno⟩
    refine ⟨(e.map_InX a).mp hin, ?_⟩
    intro v hv
    apply hno (e.invFun v)
    apply (v5_iso_preserves_Abs e (e.invFun v) a).mpr
    rw [e.right_inv v]
    exact hv
  · intro ⟨hin2, hno2⟩
    refine ⟨(e.map_InX a).mpr hin2, ?_⟩
    intro u hu
    exact hno2 (e.toFun u) ((v5_iso_preserves_Abs e u a).mp hu)

theorem v5_iso_preserves_IsQ {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2)
    (a : s1.Obj) : IsQ s1 a ↔ IsQ s2 (e.toFun a) := by
  unfold IsQ
  constructor
  · intro ⟨hval, hhand, habs⟩
    refine ⟨?_, ?_, ?_⟩
    · rw [← e.map_val a, hval]
    · intro h2
      apply hhand
      apply (e.map_Handle a (s1.Comp a)).mpr
      rw [e.map_Comp a]
      exact h2
    · rw [← e.map_L]
      exact (v5_iso_preserves_Abs e a s1.L).mp habs
  · intro ⟨hval2, hhand2, habs2⟩
    refine ⟨?_, ?_, ?_⟩
    · apply v5_iso_inj e
      rw [e.map_val a, hval2]
    · intro h1
      apply hhand2
      rw [← e.map_Comp a]
      exact (e.map_Handle a (s1.Comp a)).mp h1
    · apply (v5_iso_preserves_Abs e a s1.L).mpr
      rw [e.map_L]
      exact habs2

theorem v5_iso_preserves_IsTotalQ {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2)
    (a : s1.Obj) : IsTotalQ s1 a ↔ IsTotalQ s2 (e.toFun a) := by
  unfold IsTotalQ
  rw [v5_iso_preserves_IsQ e a, ← e.map_Comp a, e.map_InX (s1.Comp a)]

theorem v5_iso_preserves_IsCompleteInX {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2)
    (a : s1.Obj) : IsCompleteInX s1 a ↔ IsCompleteInX s2 (e.toFun a) := by
  rw [isCompleteInX_iff_derivedX s1 a, isCompleteInX_iff_derivedX s2 (e.toFun a),
      ← v5_iso_map_derivedX e]
  exact ⟨fun h => congrArg e.toFun h, fun h => v5_iso_inj e h⟩

theorem v5_iso_preserves_SurvivesPartial {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2)
    (a u : s1.Obj) : SurvivesPartial s1 a u ↔ SurvivesPartial s2 (e.toFun a) (e.toFun u) := by
  unfold SurvivesPartial
  rw [e.map_InX a, e.map_InX u, ← e.map_remove a u, ← e.map_bot]
  exact ⟨fun ⟨ha, hu, hne⟩ => ⟨ha, hu, fun h => hne (v5_iso_inj e h)⟩,
         fun ⟨ha, hu, hne⟩ => ⟨ha, hu, fun h => hne (congrArg e.toFun h)⟩⟩

theorem v5_iso_preserves_SurvivesIntact {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2)
    (a u : s1.Obj) : SurvivesIntact s1 a u ↔ SurvivesIntact s2 (e.toFun a) (e.toFun u) := by
  unfold SurvivesIntact
  rw [e.map_InX a, e.map_InX u, ← e.map_remove a u, ← e.map_bot]
  exact ⟨fun ⟨ha, hu, hne, heq⟩ => ⟨ha, hu, fun h => hne (v5_iso_inj e h), congrArg e.toFun heq⟩,
         fun ⟨ha, hu, hne, heq⟩ => ⟨ha, hu, fun h => hne (congrArg e.toFun h), v5_iso_inj e heq⟩⟩

/-- Theorem A1 (`v5_iso_preserves_all`):
    Every defined v0.5 predicate is 100% invariant under `SystemIsoV5`. -/
theorem v5_iso_preserves_all {s1 s2 : CantorBooleanTotalSystem} (e : SystemIsoV5 s1 s2)
    (a : s1.Obj) :
    (s1.InX a ↔ s2.InX (e.toFun a)) ∧
    (IsRealInX s1 a ↔ IsRealInX s2 (e.toFun a)) ∧
    (FalsifierS s1 a ↔ FalsifierS s2 (e.toFun a)) ∧
    (IsQ s1 a ↔ IsQ s2 (e.toFun a)) ∧
    (IsTotalQ s1 a ↔ IsTotalQ s2 (e.toFun a)) ∧
    (IsCompleteInX s1 a ↔ IsCompleteInX s2 (e.toFun a)) :=
  ⟨e.map_InX a,
   v5_iso_preserves_IsRealInX e a,
   v5_iso_preserves_FalsifierS e a,
   v5_iso_preserves_IsQ e a,
   v5_iso_preserves_IsTotalQ e a,
   v5_iso_preserves_IsCompleteInX e a⟩

/-- Generic transport of a `CantorBooleanTotalSystem` along a bijection to a distinct carrier type. -/
def transportV5System (s : CantorBooleanTotalSystem) {β : Type}
    (toB : s.Obj → β) (ofB : β → s.Obj)
    (hleft : ∀ a, ofB (toB a) = a) (hright : ∀ b, toB (ofB b) = b) :
    CantorBooleanTotalSystem where
  Obj := β
  InX := fun b => s.InX (ofB b)
  L := toB s.L
  bot := toB s.bot
  PartOf := fun x y => s.PartOf (ofB x) (ofB y)
  partOf_refl := fun x => s.partOf_refl (ofB x)
  partOf_antisymm := fun x y hxy hyx => by
    have h := s.partOf_antisymm (ofB x) (ofB y) hxy hyx
    have h' := congrArg toB h
    rw [hright, hright] at h'
    exact h'
  partOf_trans := fun x y z hxy hyz => s.partOf_trans (ofB x) (ofB y) (ofB z) hxy hyz
  L_inX := by simp only [hleft]; exact s.L_inX
  bot_inX := by simp only [hleft]; exact s.bot_inX
  bot_ne_L := fun h => s.bot_ne_L (by have h' := congrArg ofB h; simp only [hleft] at h'; exact h')
  bot_le := fun x hx => by simp only [hleft]; exact s.bot_le (ofB x) hx
  join := fun x y => toB (s.join (ofB x) (ofB y))
  meet := fun x y => toB (s.meet (ofB x) (ofB y))
  join_inX := fun x y hx hy => by simp only [hleft]; exact s.join_inX (ofB x) (ofB y) hx hy
  le_join_left := fun x y hx hy => by simp only [hleft]; exact s.le_join_left (ofB x) (ofB y) hx hy
  le_join_right := fun x y hx hy => by simp only [hleft]; exact s.le_join_right (ofB x) (ofB y) hx hy
  join_le := fun x y z hx hy hz hxz hyz => by
    simp only [hleft]; exact s.join_le (ofB x) (ofB y) (ofB z) hx hy hz hxz hyz
  meet_inX := fun x y hx hy => by simp only [hleft]; exact s.meet_inX (ofB x) (ofB y) hx hy
  meet_le_left := fun x y hx hy => by simp only [hleft]; exact s.meet_le_left (ofB x) (ofB y) hx hy
  meet_le_right := fun x y hx hy => by simp only [hleft]; exact s.meet_le_right (ofB x) (ofB y) hx hy
  le_meet := fun x y z hx hy hz hzx hzy => by
    simp only [hleft]; exact s.le_meet (ofB x) (ofB y) (ofB z) hx hy hz hzx hzy
  rem := fun x => toB (s.rem (ofB x))
  rem_inX := fun x hx => by simp only [hleft]; exact s.rem_inX (ofB x) hx
  join_rem_covers := fun x z hx hz => by
    simp only [hleft]; exact s.join_rem_covers (ofB x) (ofB z) hx hz
  remove := fun x y => toB (s.remove (ofB x) (ofB y))
  remove_inX := fun x y hx hy => by simp only [hleft]; exact s.remove_inX (ofB x) (ofB y) hx hy
  remove_le := fun x y hx hy => by simp only [hleft]; exact s.remove_le (ofB x) (ofB y) hx hy
  remove_disjoint := fun x y hx hy => by
    simp only [hleft]; exact congrArg toB (s.remove_disjoint (ofB x) (ofB y) hx hy)
  remove_covers := fun x y hx hy => by
    simp only [hleft]; exact s.remove_covers (ofB x) (ofB y) hx hy
  Expr := fun x y => s.Expr (ofB x) (ofB y)
  Handle := fun x y => s.Handle (ofB x) (ofB y)
  val := fun x => toB (s.val (ofB x))
  Comp := fun x => toB (s.Comp (ofB x))
  expr_inX := fun x y h => s.expr_inX (ofB x) (ofB y) h
  expr_irrefl := fun x => s.expr_irrefl (ofB x)
  expr_implies_partOf := fun x y h => s.expr_implies_partOf (ofB x) (ofB y) h
  proper_part_abstracted := fun x y hx hy hpart hne =>
    s.proper_part_abstracted (ofB x) (ofB y) hx hy hpart (fun h => hne (by
      have h' := congrArg toB h; simp only [hright] at h'; exact h'))
  val_inX := fun x hx => by simp only [hleft]; exact s.val_inX (ofB x) hx
  val_X := by
    simp only [hleft]
    exact congrArg toB s.val_X
  val_nonconstant := by
    match s.val_nonconstant with
    | ⟨a, ha, hne⟩ =>
      refine ⟨toB a, by simp only [hleft]; exact ha, ?_⟩
      intro h
      have h' := congrArg ofB h
      simp only [hleft] at h'
      exact hne h'
  val_nonidentity := by
    match s.val_nonidentity with
    | ⟨a, ha, hne⟩ =>
      refine ⟨toB a, by simp only [hleft]; exact ha, ?_⟩
      intro h
      have h' := congrArg ofB h
      simp only [hleft] at h'
      exact hne h'
  val_monotone := fun x y hx hy hpart => by
    simp only [hleft]; exact s.val_monotone (ofB x) (ofB y) hx hy hpart
  val_contractive := fun x hx => by simp only [hleft]; exact s.val_contractive (ofB x) hx
  comp_X_exterior := by
    simp only [hleft]
    exact s.comp_X_exterior
  proper_part_comp_inX := fun x hx hne => by
    simp only [hleft]
    apply s.proper_part_comp_inX (ofB x) hx
    intro h
    apply hne
    have h' := congrArg toB h
    simp only [hright] at h'
    simp only [hleft]
    exact h'
  X_not_handle_comp_X := by
    simp only [hleft]
    exact s.X_not_handle_comp_X
  L_not_handle_comp_L := by
    simp only [hleft]
    exact s.L_not_handle_comp_L
  expr_not_comp := fun x y hex hcomp =>
    s.expr_not_comp (ofB x) (ofB y) hex (by
      have h' := congrArg ofB hcomp; simp only [hleft] at h'; exact h')
  overlap_witness := by
    match s.overlap_witness with
    | ⟨s1, s2, hs1, hs2, hn12, hn21, hndisj⟩ =>
      refine ⟨toB s1, toB s2, by simp only [hleft]; exact hs1, by simp only [hleft]; exact hs2,
              by simp only [hleft]; exact hn12, by simp only [hleft]; exact hn21, ?_⟩
      intro h
      have h' := congrArg ofB h
      simp only [hleft] at h'
      exact hndisj h'
  num := fun n => toB (s.num n)
  num_inX := fun n => by simp only [hleft]; exact s.num_inX n
  num_partOf_L := fun n => by simp only [hleft]; exact s.num_partOf_L n
  num_ne_L := fun n h => s.num_ne_L n (by
    have h' := congrArg ofB h; simp only [hleft] at h'; exact h')
  num_inj := fun i j h => s.num_inj i j (by
    have h' := congrArg ofB h; simp only [hleft] at h'; exact h')
  addOp := fun x y => toB (s.addOp (ofB x) (ofB y))
  mulOp := fun x y => toB (s.mulOp (ofB x) (ofB y))
  add_hom := fun m n => by simp only [hleft]; exact congrArg toB (s.add_hom m n)
  mul_hom := fun m n => by simp only [hleft]; exact congrArg toB (s.mul_hom m n)
  embedSeq := fun f => toB (s.embedSeq f)
  embedSeq_inX := fun f => by simp only [hleft]; exact s.embedSeq_inX f
  embedSeq_inj := fun f g h => s.embedSeq_inj f g (by
    have h' := congrArg ofB h; simp only [hleft] at h'; exact h')
  enumL := fun n => toB (s.enumL n)
  L_countable_expr := fun x hexpr => by
    simp only [hleft] at hexpr
    match s.L_countable_expr (ofB x) hexpr with
    | ⟨n, hn⟩ =>
      refine ⟨n, ?_⟩
      have h' := congrArg toB hn
      simp only [hright] at h'
      exact h'

/-- Distinct nominal wrapper types for the phenomenal (`Q`) and physical (`P_total`) uncountable models. -/
structure PhenomV5Obj where
  raw : V5Obj

structure PhysV5Obj where
  raw : V5Obj

noncomputable def phenomenalV5Model : CantorBooleanTotalSystem :=
  transportV5System v5BooleanModel PhenomV5Obj.mk PhenomV5Obj.raw (fun _ => rfl) (fun _ => rfl)

noncomputable def physicalV5Model : CantorBooleanTotalSystem :=
  transportV5System v5BooleanModel PhysV5Obj.mk PhysV5Obj.raw (fun _ => rfl) (fun _ => rfl)

/-- Verified uncountable `SystemIsoV5` connecting `phenomenalV5Model` (`Q`) and
    `physicalV5Model` (`P_total`). -/
noncomputable def phenomenalPhysicalV5Iso : SystemIsoV5 phenomenalV5Model physicalV5Model where
  toFun := fun x => PhysV5Obj.mk x.raw
  invFun := fun y => PhenomV5Obj.mk y.raw
  left_inv := fun ⟨_⟩ => rfl
  right_inv := fun ⟨_⟩ => rfl
  map_InX := fun _ => Iff.rfl
  map_PartOf := fun _ _ => Iff.rfl
  map_join := fun _ _ => rfl
  map_meet := fun _ _ => rfl
  map_rem := fun _ => rfl
  map_remove := fun _ _ => rfl
  map_Expr := fun _ _ => Iff.rfl
  map_Handle := fun _ _ => Iff.rfl
  map_val := fun _ => rfl
  map_Comp := fun _ => rfl
  map_L := rfl
  map_bot := rfl
  map_num := fun _ => rfl
  map_addOp := fun _ _ => rfl
  map_mulOp := fun _ _ => rfl
  map_embedSeq := fun _ => rfl
  map_enumL := fun _ => rfl

/-- Theorem A2 (`v5_phenomenal_physical_iso_indistinguishable`):
    All v0.5 predicates agree identically on `phenomenalV5Model.derivedX` (`Q`) and
    `physicalV5Model.derivedX` (`P_total`). -/
theorem v5_phenomenal_physical_iso_indistinguishable :
    (phenomenalV5Model.InX phenomenalV5Model.derivedX ↔
       physicalV5Model.InX physicalV5Model.derivedX) ∧
    (IsRealInX phenomenalV5Model phenomenalV5Model.derivedX ↔
       IsRealInX physicalV5Model physicalV5Model.derivedX) ∧
    (FalsifierS phenomenalV5Model phenomenalV5Model.derivedX ↔
       FalsifierS physicalV5Model physicalV5Model.derivedX) ∧
    (IsQ phenomenalV5Model phenomenalV5Model.derivedX ↔
       IsQ physicalV5Model physicalV5Model.derivedX) ∧
    (IsTotalQ phenomenalV5Model phenomenalV5Model.derivedX ↔
       IsTotalQ physicalV5Model physicalV5Model.derivedX) ∧
    (IsCompleteInX phenomenalV5Model phenomenalV5Model.derivedX ↔
       IsCompleteInX physicalV5Model physicalV5Model.derivedX) := by
  have h := v5_iso_preserves_all phenomenalPhysicalV5Iso phenomenalV5Model.derivedX
  rw [v5_iso_map_derivedX phenomenalPhysicalV5Iso] at h
  exact h

/-- Theorem A3 (`v5_non_iso_separation_necessary`):
    NO isomorphism-invariant predicate can accept `phenomenalV5Model.derivedX` (`Q`) while
    rejecting `physicalV5Model.derivedX` (`P_total`). -/
theorem v5_non_iso_separation_necessary
    (P : (s : CantorBooleanTotalSystem) → s.Obj → Prop)
    (h_inv : ∀ s1 s2 (e : SystemIsoV5 s1 s2) a, P s1 a ↔ P s2 (e.toFun a)) :
    P phenomenalV5Model phenomenalV5Model.derivedX ↔
      P physicalV5Model physicalV5Model.derivedX := by
  have h := h_inv phenomenalV5Model physicalV5Model phenomenalPhysicalV5Iso phenomenalV5Model.derivedX
  rw [v5_iso_map_derivedX phenomenalPhysicalV5Iso] at h
  exact h

end Goal2_TheoremA_IsomorphismBarrier

section Goal2_TheoremB_CleanSymmetryBreaking

/-- Unlabeled relational automorphism preserving ONLY `(InX, Expr)` —
    no `toFun derivedX = derivedX`, no `L`, no `PartOf`, no `val`, no `remove`. -/
structure PlainRelAutoV5 (Obj : Type) (InX : Obj → Prop) (Expr : Obj → Obj → Prop) where
  toFun : Obj → Obj
  invFun : Obj → Obj
  left_inv : ∀ a, invFun (toFun a) = a
  right_inv : ∀ b, toFun (invFun b) = b
  map_InX : ∀ a, InX a ↔ InX (toFun a)
  map_Expr : ∀ a b, Expr a b ↔ Expr (toFun a) (toFun b)

theorem plain_auto_v5_preserves_Abs (sys : CantorBooleanTotalSystem)
    (σ : PlainRelAutoV5 sys.Obj sys.InX sys.Expr) (a b : sys.Obj) :
    Abs sys a b ↔ Abs sys (σ.toFun a) (σ.toFun b) := by
  unfold Abs
  rw [σ.map_Expr a b, σ.map_Expr b a]

theorem plain_auto_v5_preserves_IsRealInX (sys : CantorBooleanTotalSystem)
    (σ : PlainRelAutoV5 sys.Obj sys.InX sys.Expr) (a : sys.Obj) :
    IsRealInX sys a ↔ IsRealInX sys (σ.toFun a) := by
  constructor
  · intro ⟨hin, hno⟩
    refine ⟨(σ.map_InX a).mp hin, ?_⟩
    intro v hv
    apply hno (σ.invFun v)
    apply (plain_auto_v5_preserves_Abs sys σ (σ.invFun v) a).mpr
    rw [σ.right_inv v]
    exact hv
  · intro ⟨hin2, hno2⟩
    refine ⟨(σ.map_InX a).mpr hin2, ?_⟩
    intro u hu
    exact hno2 (σ.toFun u) ((plain_auto_v5_preserves_Abs sys σ u a).mp hu)

/-- Theorem B1 (`plain_auto_v5_fixes_X`):
    Every unlabeled `(InX, Expr)` automorphism MUST fix `derivedX` non-circularly. -/
theorem plain_auto_v5_fixes_X (sys : CantorBooleanTotalSystem)
    (σ : PlainRelAutoV5 sys.Obj sys.InX sys.Expr) :
    σ.toFun sys.derivedX = sys.derivedX :=
  unique_real_inX_v5 sys
    ((plain_auto_v5_preserves_IsRealInX sys σ sys.derivedX).mp (derivedX_isRealInX sys))

/-- Homogeneity on `InX`: unlabeled `(InX, Expr)` automorphisms act transitively on `InX`. -/
def IsHomogeneousInXV5 (sys : CantorBooleanTotalSystem) : Prop :=
  ∀ a b, sys.InX a → sys.InX b →
    ∃ σ : PlainRelAutoV5 sys.Obj sys.InX sys.Expr, σ.toFun a = b

/-- Theorem B2 (`v5_not_homogeneous_inX`):
    No `CantorBooleanTotalSystem` can be homogeneous on `InX`. -/
theorem v5_not_homogeneous_inX (sys : CantorBooleanTotalSystem) :
    ¬ IsHomogeneousInXV5 sys := by
  intro hhom
  match hhom sys.derivedX sys.L (derivedX_inX sys) sys.L_inX with
  | ⟨σ, hσ⟩ =>
    exact L_ne_derivedX_thm sys (hσ.symm.trans (plain_auto_v5_fixes_X sys σ))

/-! ### Non-Overdetermined `Option Int` Homogeneous Space (Fixes Codex v0.4 Section 6.6 Caveat) -/

def optIntInX : Option Int → Prop
  | some _ => True
  | none   => False

def optIntExpr : Option Int → Option Int → Prop
  | some i, some j => j < i
  | _,      _      => False

def optIntComp : Option Int → Option Int := fun _ => none

/-- Explicitly witnesses that `Option Int` HAS exterior elements (`none`) and satisfies
    `∀ a, ¬ optIntInX (optIntComp a)`, so it is NOT vacuously killed by `comp_X_exterior`. -/
theorem optInt_has_exterior_and_comp_exterior :
    (∃ e : Option Int, ¬ optIntInX e) ∧ (∀ a : Option Int, ¬ optIntInX (optIntComp a)) :=
  ⟨⟨none, fun h => h⟩, fun _ h => h⟩

theorem optInt_homogeneous_inX :
    ∀ a b : Option Int, optIntInX a → optIntInX b →
      ∃ σ : PlainRelAutoV5 (Option Int) optIntInX optIntExpr, σ.toFun a = b := by
  intro a b ha hb
  cases a with
  | none => exact False.elim ha
  | some ia =>
    cases b with
    | none => exact False.elim hb
    | some ib =>
      let shift : Int := ib - ia
      refine ⟨{
        toFun := fun
          | some i => some (i + shift)
          | none   => none
        invFun := fun
          | some i => some (i - shift)
          | none   => none
        left_inv := by
          intro x
          cases x with
          | none => rfl
          | some i =>
            show some (i + shift - shift) = some i
            congr 1; omega
        right_inv := by
          intro y
          cases y with
          | none => rfl
          | some i =>
            show some (i - shift + shift) = some i
            congr 1; omega
        map_InX := by
          intro x
          cases x <;> exact Iff.rfl
        map_Expr := by
          intro x y
          cases x <;> cases y <;> simp [optIntExpr]
          omega
      }, ?_⟩
      show some (ia + shift) = some ib
      congr 1; omega

/-- Theorem B3 (`option_int_homogeneous_refuted_purely_by_symmetry`):
    The non-overdetermined `Option Int` homogeneous space (with exterior `none`) CANNOT be
    the `(Obj, InX, Expr)` of any `CantorBooleanTotalSystem`, refuted purely by symmetry breaking. -/
theorem option_int_homogeneous_refuted_purely_by_symmetry
    (sys : CantorBooleanTotalSystem)
    (toOptInt : sys.Obj → Option Int)
    (ofOptInt : Option Int → sys.Obj)
    (left_inv : ∀ a, ofOptInt (toOptInt a) = a)
    (right_inv : ∀ o, toOptInt (ofOptInt o) = o)
    (inX_iff : ∀ a, sys.InX a ↔ optIntInX (toOptInt a))
    (expr_iff : ∀ a b, sys.Expr a b ↔ optIntExpr (toOptInt a) (toOptInt b)) :
    False := by
  apply v5_not_homogeneous_inX sys
  intro a b ha hb
  match optInt_homogeneous_inX (toOptInt a) (toOptInt b)
      ((inX_iff a).mp ha) ((inX_iff b).mp hb) with
  | ⟨τ, hτ⟩ =>
    refine ⟨{
      toFun := fun x => ofOptInt (τ.toFun (toOptInt x))
      invFun := fun y => ofOptInt (τ.invFun (toOptInt y))
      left_inv := fun x => by
        dsimp only
        rw [right_inv, τ.left_inv, left_inv]
      right_inv := fun y => by
        dsimp only
        rw [right_inv, τ.right_inv, left_inv]
      map_InX := fun x => by
        dsimp only
        rw [inX_iff, inX_iff, right_inv]
        exact τ.map_InX (toOptInt x)
      map_Expr := fun x y => by
        dsimp only
        rw [expr_iff, expr_iff, right_inv, right_inv]
        exact τ.map_Expr (toOptInt x) (toOptInt y)
    }, ?_⟩
    dsimp only
    rw [hτ, left_inv]

end Goal2_TheoremB_CleanSymmetryBreaking

section Goal2_TheoremD_EpistemicGroundingAndIndependence

/-- Explicit first-person / epistemic layer separated cleanly from 3rd-person structure
    (zero fiat smuggling into `CantorBooleanTotalSystem`). -/
structure EpistemicLayer (sys : CantorBooleanTotalSystem) where
  Seems : sys.Obj → Prop
  Immediate : sys.Obj → Prop

/-- Anti-Illusionist Grounding:
    1. Something appears (`∃ p, Seems p`).
    2. Every seeming is grounded in an internal immediate datum (`InX w ∧ Immediate w`).
    3. Immediate data are not directionally abstracted from anything (`¬ ∃ u, Abs u w`). -/
def AntiIllusionistGrounding {sys : CantorBooleanTotalSystem}
    (E : EpistemicLayer sys) : Prop :=
  (∃ p, E.Seems p) ∧
  (∀ p, E.Seems p → ∃ w, sys.InX w ∧ E.Immediate w) ∧
  (∀ w, E.Immediate w → ¬ ∃ u, Abs sys u w)

/-- Zombie Illusionism: no internal object is epistemically immediate. -/
def ZombieIllusionism {sys : CantorBooleanTotalSystem}
    (E : EpistemicLayer sys) : Prop :=
  ∀ w, sys.InX w → ¬ E.Immediate w

/-- Theorem D1 (`anti_illusionist_grounding_refutes_zombie`):
    Adding `AntiIllusionistGrounding` refutes `ZombieIllusionism`. -/
theorem anti_illusionist_grounding_refutes_zombie {sys : CantorBooleanTotalSystem}
    (E : EpistemicLayer sys) (h : AntiIllusionistGrounding E) :
    ¬ ZombieIllusionism E := by
  intro hz
  match h.1 with
  | ⟨p, hp⟩ =>
    match h.2.1 p hp with
    | ⟨w, hw_inX, hw_imm⟩ => exact hz w hw_inX hw_imm

/-- Theorem D2 (`anti_illusionist_grounding_forces_immediate_X`):
    `AntiIllusionistGrounding` uniquely forces `Immediate` onto the derived origin `derivedX`. -/
theorem anti_illusionist_grounding_forces_immediate_X {sys : CantorBooleanTotalSystem}
    (E : EpistemicLayer sys) (h : AntiIllusionistGrounding E) :
    E.Immediate sys.derivedX := by
  match h.1 with
  | ⟨p, hp⟩ =>
    match h.2.1 p hp with
    | ⟨w, hw_inX, hw_imm⟩ =>
      have hreal : IsRealInX sys w :=
        ⟨hw_inX, fun u hu => h.2.2 w hw_imm ⟨u, hu⟩⟩
      have heq : w = sys.derivedX := unique_real_inX_v5 sys hreal
      exact heq ▸ hw_imm

/-- Model 1 over `v5BooleanModel`: Functional / Zombie Illusionist layer (seeming without immediacy). -/
noncomputable def functionalIllusionLayer : EpistemicLayer v5BooleanModel where
  Seems := fun a => a = v5BooleanModel.L
  Immediate := fun _ => False

/-- Theorem D3 (`functional_illusion_v5_consistent`):
    `ZombieIllusionism` with active `Seems` is 100% consistent with `v5BooleanModel`. -/
theorem functional_illusion_v5_consistent :
    (∃ p, functionalIllusionLayer.Seems p) ∧
    ZombieIllusionism functionalIllusionLayer ∧
    ¬ AntiIllusionistGrounding functionalIllusionLayer :=
  ⟨⟨v5BooleanModel.L, rfl⟩,
   fun _ _ h => h,
   fun h => anti_illusionist_grounding_refutes_zombie functionalIllusionLayer h (fun _ _ f => f)⟩

/-- Model 2 over `v5BooleanModel`: Phenomenally grounded layer (`Immediate a ↔ a = derivedX`). -/
noncomputable def phenomenalGroundedLayer : EpistemicLayer v5BooleanModel where
  Seems := fun a => a = v5BooleanModel.L
  Immediate := fun a => a = v5BooleanModel.derivedX

/-- Theorem D4 (`phenomenal_grounded_v5_consistent`):
    `AntiIllusionistGrounding` is 100% consistent with the exact same `v5BooleanModel`. -/
theorem phenomenal_grounded_v5_consistent :
    AntiIllusionistGrounding phenomenalGroundedLayer ∧
    ¬ ZombieIllusionism phenomenalGroundedLayer ∧
    phenomenalGroundedLayer.Immediate v5BooleanModel.derivedX := by
  have hground : AntiIllusionistGrounding phenomenalGroundedLayer :=
    ⟨⟨v5BooleanModel.L, rfl⟩,
     fun _ _ => ⟨v5BooleanModel.derivedX, derivedX_inX v5BooleanModel, rfl⟩,
     fun w hw ⟨u, hu⟩ => (derivedX_isRealInX v5BooleanModel).2 u (hw ▸ hu)⟩
  exact ⟨hground,
         anti_illusionist_grounding_refutes_zombie phenomenalGroundedLayer hground,
         rfl⟩

/-- Theorem D5 (`anti_illusionist_grounding_independent_of_v5` — Exact Logical Isolation):
    Over the EXACT SAME uncountable Boolean model `v5BooleanModel`, both
    `AntiIllusionistGrounding` and `ZombieIllusionism` are consistent.
    Therefore `AntiIllusionistGrounding` is strictly logically independent of pure
    3rd-person structural axioms (`CantorBooleanTotalSystem`). -/
theorem anti_illusionist_grounding_independent_of_v5 :
    (∃ E : EpistemicLayer v5BooleanModel, AntiIllusionistGrounding E) ∧
    (∃ E : EpistemicLayer v5BooleanModel, ZombieIllusionism E ∧ ¬ AntiIllusionistGrounding E) :=
  ⟨⟨phenomenalGroundedLayer, phenomenal_grounded_v5_consistent.1⟩,
   ⟨functionalIllusionLayer, functional_illusion_v5_consistent.2.1,
    functional_illusion_v5_consistent.2.2⟩⟩

end Goal2_TheoremD_EpistemicGroundingAndIndependence

end QualiaAbstractionV5
