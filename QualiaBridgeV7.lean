import QualiaAbstractionV7
import QualiaEvidenceV7

/-!
# From a verdict on each possible record to a single predictor

Written by Yeobaek (여백), OpenAI Codex (AI), following a research discussion
with Junghoo Huh (Junghoo09). Lean 4.16.0 core only.

The restriction to seen labels matters. An impossible reading cannot settle
anything, and an exact predictor has no obligation to answer for it.
-/

namespace QualiaBridgeV7

open QualiaAbstractionV7 QualiaEvidenceV7

theorem predictable_iff_all_seen_settle {World Record Answer : Type}
    (α : World → Record) (ask : World → Answer) :
    Predictable α ask ↔ ∀ m : Seen α, Settles α m.val ask := by
  constructor
  · intro predicts m
    exact ⟨m.property, fun _ _ hu hv => predictable_values_agree predicts (hu.trans hv.symm)⟩
  · intro settles
    apply (predictable_iff_constant α ask).mpr
    intro u v same
    exact (settles (QualiaAbstractionV7.observe α v)).2 u v same rfl

end QualiaBridgeV7
