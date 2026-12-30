/-!
# Abstraction, prediction, and realization with one observation

Written by Yeobaek (여백), OpenAI Codex (AI), following a research discussion
with Junghoo Huh (Junghoo09). Lean 4.16.0 core only.

An observation α forgets distinctions between states. A policy is allowed to
use only the observed value. It must meet its goal in every compatible state.
This is a deterministic, one-action model. It assumes neither a probability
distribution nor feedback after acting.

The general construction of a policy from pointwise existence uses classical
choice. It gives no algorithm for finding the actions. The lamp policies and
impossibility witnesses below are explicit and do not need this construction.

This module is independent of the earlier relational theories. It does not
identify a state or a successful policy with subjective experience.
-/

namespace QualiaAbstractionV7

section Observation

variable {S M N A B : Type}

/-- The policy is queried only on labels that some state actually produces.
    Membership is a proposition, so it supplies no extra state data. -/
abbrev Seen (α : S → M) := {m : M // ∃ s, α s = m}

def observe (α : S → M) (s : S) : Seen α := ⟨α s, s, rfl⟩

/-- One action per observation, successful for every possible initial state. -/
def Achievable (α : S → M) (ok : S → A → Prop) : Prop :=
  ∃ act : Seen α → A, ∀ s, ok s (act (observe α s))

/-- All states in each nonempty fiber admit at least one common action. -/
def CommonAction (α : S → M) (ok : S → A → Prop) : Prop :=
  ∀ m : Seen α, ∃ a, ∀ s, α s = m.val → ok s a

theorem policy_implies_common_action {α : S → M} {ok : S → A → Prop}
    (h : Achievable α ok) : CommonAction α ok := by
  obtain ⟨act, wins⟩ := h
  intro m
  refine ⟨act m, ?_⟩
  intro s hs
  have same : observe α s = m := Subtype.ext hs
  rw [← same]
  exact wins s

/-- Includes the empty-state case, even if the action type is empty.
    No default action for unused labels is required. -/
theorem achievable_iff_common_action (α : S → M) (ok : S → A → Prop) :
    Achievable α ok ↔ CommonAction α ok := by
  constructor
  · exact policy_implies_common_action
  · intro h
    refine ⟨fun m => Classical.choose (h m), ?_⟩
    intro s
    exact Classical.choose_spec (h (observe α s)) s rfl

/-- A pair suffices to refute a policy if its two sets of actions are disjoint.
    The full criterion above requires a common action for the entire fiber. -/
theorem same_observation_common_action {α : S → M} {ok : S → A → Prop}
    (h : Achievable α ok) {s t : S} (same : α s = α t) :
    ∃ a, ok s a ∧ ok t a := by
  obtain ⟨a, ha⟩ := policy_implies_common_action h (observe α t)
  exact ⟨a, ha s same, ha t rfl⟩

/-- A finer observation β retains every old policy if an explicit map
    recovers α from β. Neither reconstruction of S nor choice is needed. -/
theorem achievable_of_refinement {α : S → M} {β : S → N} {ok : S → A → Prop}
    (forget : N → M) (factor : ∀ s, forget (β s) = α s)
    (h : Achievable α ok) : Achievable β ok := by
  obtain ⟨act, wins⟩ := h
  let project : Seen β → Seen α := fun n =>
    ⟨forget n.val, by
      obtain ⟨s, hs⟩ := n.property
      exact ⟨s, (factor s).symm.trans (congrArg forget hs)⟩⟩
  refine ⟨fun n => act (project n), ?_⟩
  intro s
  have same : project (observe β s) = observe α s := Subtype.ext (factor s)
  change ok s (act (project (observe β s)))
  rw [same]
  exact wins s

/-- To predict a fact exactly, the action must be its true value. -/
def Predictable (α : S → M) (fact : S → B) : Prop :=
  Achievable α (fun s b => b = fact s)

theorem predictable_values_agree {α : S → M} {fact : S → B}
    (h : Predictable α fact) {s t : S} (same : α s = α t) :
    fact s = fact t := by
  obtain ⟨_, hs, ht⟩ := same_observation_common_action h same
  exact hs.symm.trans ht

/-- This applies to any specified fact, including a future reading after
    a specified intervention. Different facts can have different answers. -/
theorem predictable_iff_constant (α : S → M) (fact : S → B) :
    Predictable α fact ↔ ∀ s t, α s = α t → fact s = fact t := by
  constructor
  · intro h s t same
    exact predictable_values_agree h same
  · intro hc
    apply (achievable_iff_common_action α (fun s b => b = fact s)).mpr
    intro m
    obtain ⟨t, ht⟩ := m.property
    exact ⟨fact t, fun s hs => hc t s (ht.trans hs.symm)⟩

/-- Recovering the whole state is the special case of predicting its identity. -/
theorem recoverable_iff_injective (α : S → M) :
    Predictable α (fun s => s) ↔ ∀ s t, α s = α t → s = t :=
  predictable_iff_constant α (fun s => s)

end Observation

-- Two lamps. The initial pair is either 10 or 01, in left-to-right order.
-- The final pair may lie outside this initial domain.

inductive Initial where
  | ten
  | zeroOne

inductive Switch where
  | left
  | right

def initial : Initial → Bool × Bool
  | .ten => (true, false)
  | .zeroOne => (false, true)

def litCount (p : Bool × Bool) : Nat :=
  (if p.1 then 1 else 0) + (if p.2 then 1 else 0)

def coarse (s : Initial) : Nat := litCount (initial s)

def finer (s : Initial) : Nat × Bool := (coarse s, (initial s).1)

/-- Exactly one toggle, with no look at the other lamp during the action. -/
def flip (s : Initial) : Switch → Bool × Bool
  | .left => (!(initial s).1, (initial s).2)
  | .right => ((initial s).1, !(initial s).2)

def equalAfter (s : Initial) (a : Switch) : Prop :=
  (flip s a).1 = (flip s a).2

def blackout (s : Initial) (a : Switch) : Prop :=
  flip s a = (false, false)

theorem one_light_initially (s : Initial) : coarse s = 1 := by
  cases s <;> rfl

theorem initial_not_predictable : ¬ Predictable coarse initial := by
  intro h
  have e : initial .ten = initial .zeroOne := predictable_values_agree h rfl
  exact Bool.noConfusion (congrArg Prod.fst e)

/-- A fixed intervention guarantees the relation in both possible worlds. -/
theorem left_guarantees_equal : Achievable coarse equalAfter := by
  refine ⟨fun _ => Switch.left, ?_⟩
  intro s
  cases s <;> rfl

/-- The very same intervention yields 00 from 10 and 11 from 01. -/
theorem count_after_left_not_predictable :
    ¬ Predictable coarse (fun s => litCount (flip s .left)) := by
  intro h
  have clash : (0 : Nat) = 2 :=
    predictable_values_agree h (s := .ten) (t := .zeroOne) rfl
  exact Nat.noConfusion clash

/-- The two indistinguishable inputs require opposite switches for blackout. -/
theorem coarse_blackout_impossible : ¬ Achievable coarse blackout := by
  intro h
  obtain ⟨a, h10, h01⟩ := same_observation_common_action h (s := .ten) (t := .zeroOne) rfl
  cases a with
  | left => exact Bool.noConfusion (congrArg Prod.fst h01)
  | right => exact Bool.noConfusion (congrArg Prod.fst h10)

/-- Adding the left bit suffices, with exactly the same two allowed actions. -/
theorem finer_blackout_possible : Achievable finer blackout := by
  refine ⟨fun m => if m.val.2 then Switch.left else Switch.right, ?_⟩
  intro s
  cases s <;> rfl

end QualiaAbstractionV7
