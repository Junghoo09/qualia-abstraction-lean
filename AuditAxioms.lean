import QualiaAbstraction
import QualiaAbstractionV3

-- =============================================================================
-- v0.2: QualiaAbstraction (Minimal Relational System + Formal Negative Results)
-- =============================================================================

-- Core Positive Theorems (v0.2)
#print axioms QualiaAbstraction.abs_ne
#print axioms QualiaAbstraction.expr_refutes_reverse_abs
#print axioms QualiaAbstraction.abs_asymm
#print axioms QualiaAbstraction.falsifierS_refutes_real
#print axioms QualiaAbstraction.real_iff_not_falsifierS
#print axioms QualiaAbstraction.not_isQ_L
#print axioms QualiaAbstraction.bottom_not_isQ
#print axioms QualiaAbstraction.contrapositive_exterior_falsification
#print axioms QualiaAbstraction.conditional_X_isQ
#print axioms QualiaAbstraction.not_expr_reverse_insufficient_witness

-- Consistency Model (toySystem, v0.2)
#print axioms QualiaAbstraction.toy_q_isQ
#print axioms QualiaAbstraction.toy_q_isReal
#print axioms QualiaAbstraction.toy_q_no_falsifier
#print axioms QualiaAbstraction.toy_zero_passes_1_and_2
#print axioms QualiaAbstraction.toy_zero_not_isQ
#print axioms QualiaAbstraction.toy_zero_not_isReal
#print axioms QualiaAbstraction.toy_out_unrelated
#print axioms QualiaAbstraction.toy_out_isReal
#print axioms QualiaAbstraction.toy_out_not_isQ
#print axioms QualiaAbstraction.toy_refutes_theorem7_premise

-- Formal Negative Results (Codex v0.1 Audit Formalized in v0.2)
#print axioms QualiaAbstraction.twoBitComp_ne
#print axioms QualiaAbstraction.twoBitComp_involutive
#print axioms QualiaAbstraction.twoBitCircuit_isQ
#print axioms QualiaAbstraction.twoBitCircuit_isReal
#print axioms QualiaAbstraction.twoBitCircuit_no_falsifier
#print axioms QualiaAbstraction.twoBitCircuit_satisfies_all_criteria
#print axioms QualiaAbstraction.chain_b_isQ
#print axioms QualiaAbstraction.chain_b_falsifierS
#print axioms QualiaAbstraction.chain_b_not_isReal
#print axioms QualiaAbstraction.falsifierS_does_not_refute_isQ
#print axioms QualiaAbstraction.independence_2x2_single_model
#print axioms QualiaAbstraction.independence_2x2
#print axioms QualiaAbstraction.multiQ_extensional_equiv
#print axioms QualiaAbstraction.multiQ_non_unique
#print axioms QualiaAbstraction.cycle3_no_real

-- =============================================================================
-- v0.3: QualiaAbstractionV3 (Restored 12/12 Total-System Axioms)
-- =============================================================================

-- Restored Core Total-System Theorems (v0.3)
#print axioms QualiaAbstractionV3.abs_ne
#print axioms QualiaAbstractionV3.expr_refutes_reverse_abs
#print axioms QualiaAbstractionV3.abs_asymm
#print axioms QualiaAbstractionV3.falsifierS_refutes_real
#print axioms QualiaAbstractionV3.X_isReal
#print axioms QualiaAbstractionV3.X_no_falsifierS
#print axioms QualiaAbstractionV3.proper_part_falsified_by_S
#print axioms QualiaAbstractionV3.proper_part_not_isReal
#print axioms QualiaAbstractionV3.unique_real_in_X
#print axioms QualiaAbstractionV3.no_two_reals_in_X
#print axioms QualiaAbstractionV3.exists_real_in_X
#print axioms QualiaAbstractionV3.X_abstracts_L
#print axioms QualiaAbstractionV3.L_not_isReal
#print axioms QualiaAbstractionV3.L_not_isQ
#print axioms QualiaAbstractionV3.X_isQ
#print axioms QualiaAbstractionV3.two_bit_partial_lut_fails_total_system
#print axioms QualiaAbstractionV3.X_is_complete_in_X
#print axioms QualiaAbstractionV3.proper_part_incomplete_in_X
#print axioms QualiaAbstractionV3.contrapositive_L_handles_comp_refutes_eq_X
#print axioms QualiaAbstractionV3.ablation_survival_refutes_abs
#print axioms QualiaAbstractionV3.proper_part_removal_dep_on_X

-- Constructive Consistency Model & Honest Open Frontier (v0.3)
#print axioms QualiaAbstractionV3.totalToy_X_isReal
#print axioms QualiaAbstractionV3.totalToy_X_isQ
#print axioms QualiaAbstractionV3.totalToy_part_falsified
#print axioms QualiaAbstractionV3.totalToy_part_not_isReal
#print axioms QualiaAbstractionV3.physicalTotal_also_valid
