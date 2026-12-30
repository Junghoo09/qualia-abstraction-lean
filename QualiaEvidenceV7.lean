/-!
# Which questions can a record settle?

Written by OpenAI Codex (AI, Yeobaek / 여백) from discussion with Junghoo09.

The rules of reasoning stay fixed. The records we supply can vary. Each
record is an exact observation of a single event. The conclusions depend
on the chosen space of possibilities and the fidelity of these records.
-/

namespace QualiaEvidenceV7

/-! ## 1. Evidence and refinement -/

variable {World Record Extra Answer : Type}

/-- A reading settles a question when it is possible and all the worlds
    giving that reading agree on the answer. This is a semantic criterion.
    It does not supply a decision procedure for arbitrary world spaces. -/
def Settles (observe : World → Record) (r : Record) (ask : World → Answer) : Prop :=
  (∃ w, observe w = r) ∧
  ∀ u v, observe u = r → observe v = r → ask u = ask v

/-- Both observations refer to the very same world. -/
def joint (observe : World → Record) (extra : World → Extra) (w : World) :
    Record × Extra :=
  (observe w, extra w)

variable {observe : World → Record} {r : Record} {ask : World → Answer}

theorem no_support_no_verdict (absent : ¬ ∃ w, observe w = r) :
    ¬ Settles observe r ask :=
  fun h => absent h.1

theorem disagreement_blocks_verdict {u v : World}
    (hu : observe u = r) (hv : observe v = r) (differ : ask u ≠ ask v) :
    ¬ Settles observe r ask :=
  fun h => differ (h.2 u v hu hv)

/-- Compatible extra evidence preserves every question already settled. -/
theorem extend_supported {extra : World → Extra} {e : Extra}
    (old : Settles observe r ask)
    (possible : ∃ w, joint observe extra w = (r, e)) :
    Settles (joint observe extra) (r, e) ask :=
  ⟨possible, fun u v hu hv => old.2 u v (congrArg Prod.fst hu) (congrArg Prod.fst hv)⟩

/-- Appending a deterministic summary of the original reading leaves
    exactly the same questions settled. The original reading is retained. -/
theorem derived_record_iff (f : Record → Extra) :
    Settles (joint observe (fun w => f (observe w))) (r, f r) ask ↔
    Settles observe r ask := by
  have lift (w : World) (hw : observe w = r) :
      joint observe (fun v => f (observe v)) w = (r, f r) :=
    congrArg (fun t => (t, f t)) hw
  constructor
  · intro h
    obtain ⟨w, hw⟩ := h.1
    exact ⟨⟨w, congrArg Prod.fst hw⟩, fun u v hu hv => h.2 u v (lift u hu) (lift v hv)⟩
  · intro h
    obtain ⟨w, hw⟩ := h.1
    exact extend_supported h ⟨w, lift w hw⟩

/-! ## 2. Two lamps and an unobserved label -/

abbrev Lamps := Bool × Bool

def leftLamp (w : Lamps) : Bool := w.1
def rightLamp (w : Lamps) : Bool := w.2
def same (w : Lamps) : Bool := w.1 == w.2

theorem left_alone_insufficient (l : Bool) :
    ¬ Settles leftLamp l rightLamp := by
  refine disagreement_blocks_verdict (u := (l, false)) (v := (l, true)) rfl rfl ?_
  exact fun h => Bool.noConfusion h

theorem same_alone_insufficient (e : Bool) :
    ¬ Settles same e rightLamp := by
  refine disagreement_blocks_verdict (u := (e, true)) (v := (!e, false)) ?_ ?_ ?_
  · cases e <;> rfl
  · cases e <;> rfl
  · exact fun h => Bool.noConfusion h

/-- Read the left value and the equality flag, in that order. -/
def decodeRight (p : Bool × Bool) : Bool := if p.2 then p.1 else !p.1

theorem paired_sufficient (l e : Bool) :
    Settles (joint leftLamp same) (l, e) rightLamp := by
  have recover (w : Lamps) : rightLamp w = decodeRight (joint leftLamp same w) := by
    obtain ⟨a, b⟩ := w
    cases a <;> cases b <;> rfl
  refine ⟨⟨(l, decodeRight (l, e)), ?_⟩, ?_⟩
  · cases l <;> cases e <;> rfl
  · intro u v hu hv
    exact (recover u).trans ((congrArg decodeRight (hu.trans hv.symm)).trans (recover v).symm)

/-- Countermodel for an unsupported inference about experience. Suppose
    both values of a hypothetical label are allowed over the same world
    and observations ignore that label. Even complete access to the old
    world then leaves the label open. Whether experience admits any such
    variation is a separate question. This model leaves Q unspecified. -/
theorem unseen_label_underdetermined (readout : World → Record) (w : World) :
    ¬ Settles (fun t : World × Bool => readout t.1) (readout w) Prod.snd := by
  refine disagreement_blocks_verdict (u := (w, false)) (v := (w, true)) rfl rfl ?_
  exact fun h => Bool.noConfusion h

end QualiaEvidenceV7
