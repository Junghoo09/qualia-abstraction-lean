import QualiaAbstraction
import QualiaAbstractionV3
import QualiaAbstractionV4
import QualiaAbstractionV5
import QualiaAbstractionV6
import QualiaAbstractionV7
import QualiaEvidenceV7
import QualiaBridgeV7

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

-- =============================================================================
-- v0.4: QualiaAbstractionV4 (InfiniteTotalSystem, Acyclicity, Ablation,
--       Isomorphism Invariance, & Automorphism Symmetry Breaking)
-- =============================================================================

-- Goal 1.1: Pigeonhole Principle & Finite / Circuit Impossibility
#print axioms QualiaAbstractionV4.no_inj_nat_to_fin
#print axioms QualiaAbstractionV4.no_inj_to_fin_of_v4
#print axioms QualiaAbstractionV4.no_finite_model_of_v4
#print axioms QualiaAbstractionV4.bit2ToFin4_inj
#print axioms QualiaAbstractionV4.no_2bit_circuit_model_of_v4
#print axioms QualiaAbstractionV4.kBitToFin_inj
#print axioms QualiaAbstractionV4.no_kbit_circuit_model_of_v4

-- Goal 1.2: Strict Transitivity & Universal Acyclicity
#print axioms QualiaAbstractionV4.abs_ne
#print axioms QualiaAbstractionV4.expr_refutes_reverse_abs
#print axioms QualiaAbstractionV4.abs_asymm
#print axioms QualiaAbstractionV4.abs_trans_thm
#print axioms QualiaAbstractionV4.no_cycle2
#print axioms QualiaAbstractionV4.no_cycle3
#print axioms QualiaAbstractionV4.absPath_implies_abs
#print axioms QualiaAbstractionV4.no_abs_cycle

-- Goal 1.3: Non-Trivial Causal Ablation
#print axioms QualiaAbstractionV4.ablation_survival_refutes_abs
#print axioms QualiaAbstractionV4.self_does_not_survive_removal
#print axioms QualiaAbstractionV4.removal_dep_transitive
#print axioms QualiaAbstractionV4.proper_part_removal_dep_on_X
#print axioms QualiaAbstractionV4.code_depends_on_L_and_X
#print axioms QualiaAbstractionV4.trivial_not_expr_fails_ablation

-- Goal 1.4: Domain-Scoped IsRealInX, Global Uniqueness, & Tight IsQ Analysis
#print axioms QualiaAbstractionV4.falsifierS_refutes_realInX
#print axioms QualiaAbstractionV4.realInX_iff_inX_and_not_falsifierS
#print axioms QualiaAbstractionV4.exterior_not_isRealInX
#print axioms QualiaAbstractionV4.X_isRealInX
#print axioms QualiaAbstractionV4.X_no_falsifierS
#print axioms QualiaAbstractionV4.proper_part_falsified_by_S
#print axioms QualiaAbstractionV4.proper_part_not_isRealInX
#print axioms QualiaAbstractionV4.unique_real_in_X
#print axioms QualiaAbstractionV4.isRealInX_iff_X
#print axioms QualiaAbstractionV4.no_two_reals_in_X
#print axioms QualiaAbstractionV4.exists_real_in_X
#print axioms QualiaAbstractionV4.X_abstracts_L
#print axioms QualiaAbstractionV4.X_abstracts_code
#print axioms QualiaAbstractionV4.L_not_isRealInX
#print axioms QualiaAbstractionV4.L_not_isQ
#print axioms QualiaAbstractionV4.X_isQ
#print axioms QualiaAbstractionV4.isQ_implies_inX
#print axioms QualiaAbstractionV4.external_not_isQ
#print axioms QualiaAbstractionV4.global_isRealInX_and_isQ_iff_X
#print axioms QualiaAbstractionV4.isQ_and_no_falsifierS_iff_X
#print axioms QualiaAbstractionV4.falsifierS_refutes_eq_X
#print axioms QualiaAbstractionV4.X_is_complete_in_X
#print axioms QualiaAbstractionV4.proper_part_incomplete_in_X
#print axioms QualiaAbstractionV4.contrapositive_L_handles_comp_refutes_eq_X
#print axioms QualiaAbstractionV4.no_proper_above_L_makes_isQ_iff_X

-- Goal 1.5: Constructive Infinite Consistency Model & Honest Bridge Witness
#print axioms QualiaAbstractionV4.infModel_X_isRealInX
#print axioms QualiaAbstractionV4.infModel_X_isQ
#print axioms QualiaAbstractionV4.infModel_ext_not_isRealInX
#print axioms QualiaAbstractionV4.infModel_code_falsified
#print axioms QualiaAbstractionV4.intermediate_bridge_isQ_and_falsified

-- Goal 2.1: Structural Isomorphism Invariance & Q vs P_total Showdown
#print axioms QualiaAbstractionV4.iso_toFun_inj
#print axioms QualiaAbstractionV4.iso_toFun_surj
#print axioms QualiaAbstractionV4.iso_preserves_Abs
#print axioms QualiaAbstractionV4.iso_preserves_FalsifierS
#print axioms QualiaAbstractionV4.iso_preserves_IsRealInX
#print axioms QualiaAbstractionV4.iso_preserves_IsQ
#print axioms QualiaAbstractionV4.iso_preserves_IsCompleteInX
#print axioms QualiaAbstractionV4.iso_preserves_all_predicates
#print axioms QualiaAbstractionV4.phenomenal_physical_iso_indistinguishable
#print axioms QualiaAbstractionV4.non_iso_separation_necessary

-- Goal 2.2: Non-Circular Automorphism Symmetry Breaking
#print axioms QualiaAbstractionV4.plain_auto_preserves_Abs
#print axioms QualiaAbstractionV4.plain_auto_preserves_IsRealInX
#print axioms QualiaAbstractionV4.plain_auto_fixes_X
#print axioms QualiaAbstractionV4.automorphism_transitivity_refutes_total_system
#print axioms QualiaAbstractionV4.homogeneous_int_order_cannot_be_total_system
#print axioms QualiaAbstractionV4.symmetry_break_eliminates_symmetric_origin

-- =============================================================================
-- v0.5: QualiaAbstractionV5 (Cantor-Boolean Mereological Total-System,
--       Operational Ablation, Internal Arithmetic, Non-Degenerate Reflective val,
--       & 4-Theorem Goal 2 Verdict — 100% Public Theorems, 0 Private Theorems)
-- =============================================================================

-- Part 1: Cantor Diagonalization, Countable/Computable Impossibility, & Derived Origin
#print axioms QualiaAbstractionV5.eq_rec_inj_v5
#print axioms QualiaAbstractionV5.cantor_no_surj_nat_to_inX
#print axioms QualiaAbstractionV5.cantor_diagonal_unexpressible_in_L
#print axioms QualiaAbstractionV5.no_countable_model_of_v5
#print axioms QualiaAbstractionV5.no_nat_model_of_v5
#print axioms QualiaAbstractionV5.optionNatToNat_inj
#print axioms QualiaAbstractionV5.no_option_nat_model_of_v5
#print axioms QualiaAbstractionV5.listBoolToNat_pos
#print axioms QualiaAbstractionV5.listBoolToNat_inj
#print axioms QualiaAbstractionV5.no_list_bool_model_of_v5
#print axioms QualiaAbstractionV5.no_finite_model_of_v5
#print axioms QualiaAbstractionV5.bit2ToNat_inj
#print axioms QualiaAbstractionV5.no_2bit_circuit_model_of_v5
#print axioms QualiaAbstractionV5.kBitToNat_inj
#print axioms QualiaAbstractionV5.no_kbit_circuit_model_of_v5
#print axioms QualiaAbstractionV5.derivedX_inX
#print axioms QualiaAbstractionV5.inX_partOf_derivedX
#print axioms QualiaAbstractionV5.join_rem_eq_derivedX
#print axioms QualiaAbstractionV5.total_abstracts_parts_derived
#print axioms QualiaAbstractionV5.L_ne_derivedX_thm
#print axioms QualiaAbstractionV5.derivedX_abstracts_L
#print axioms QualiaAbstractionV5.abs_ne_v5
#print axioms QualiaAbstractionV5.abs_asymm_v5
#print axioms QualiaAbstractionV5.abs_trans_derived
#print axioms QualiaAbstractionV5.no_cycle2_v5
#print axioms QualiaAbstractionV5.no_cycle3_v5
#print axioms QualiaAbstractionV5.absPath_implies_abs_v5
#print axioms QualiaAbstractionV5.no_abs_cycle_v5
#print axioms QualiaAbstractionV5.derivedX_isRealInX
#print axioms QualiaAbstractionV5.unique_real_inX_v5
#print axioms QualiaAbstractionV5.isRealInX_iff_derivedX
#print axioms QualiaAbstractionV5.exists_unique_origin_derived
#print axioms QualiaAbstractionV5.exterior_not_isRealInX_v5
#print axioms QualiaAbstractionV5.isCompleteInX_iff_derivedX
#print axioms QualiaAbstractionV5.derivedX_isQ
#print axioms QualiaAbstractionV5.derivedX_isTotalQ
#print axioms QualiaAbstractionV5.isTotalQ_iff_derivedX
#print axioms QualiaAbstractionV5.const_val_fails_v5
#print axioms QualiaAbstractionV5.id_val_fails_v5
#print axioms QualiaAbstractionV5.val_bot_eq_bot
#print axioms QualiaAbstractionV5.L_abstracts_num
#print axioms QualiaAbstractionV5.L_infinite_expr_derived
#print axioms QualiaAbstractionV5.addOp_comm_on_num
#print axioms QualiaAbstractionV5.mulOp_comm_on_num

-- Part 2: Operational Ablation, Trivial Auto-Extension Refutation, & Linear Order Impossibility
#print axioms QualiaAbstractionV5.join_bot_left
#print axioms QualiaAbstractionV5.remove_disjoint_thm
#print axioms QualiaAbstractionV5.partOf_implies_remove_eq_bot
#print axioms QualiaAbstractionV5.proper_part_implies_remove_ne_bot
#print axioms QualiaAbstractionV5.no_self_survival_partial
#print axioms QualiaAbstractionV5.abs_implies_removal_dep_partial
#print axioms QualiaAbstractionV5.dep_monotone_partOf_partial
#print axioms QualiaAbstractionV5.no_self_survival_intact
#print axioms QualiaAbstractionV5.abs_destroys_intact
#print axioms QualiaAbstractionV5.overlap_destroys_intact
#print axioms QualiaAbstractionV5.trivial_not_expr_fails_v5
#print axioms QualiaAbstractionV5.trivial_neq_not_expr_fails_v5
#print axioms QualiaAbstractionV5.trivial_neq_not_abs_fails_v5
#print axioms QualiaAbstractionV5.no_linear_order_admits_remove
#print axioms QualiaAbstractionV5.no_linear_order_admits_ablation

-- Part 3: Constructive Uncountable Boolean Consistency Model (v5BooleanModel)
#print axioms QualiaAbstractionV5.decodeEven_zero
#print axioms QualiaAbstractionV5.decodeEven_one
#print axioms QualiaAbstractionV5.decodeEven_two_mul
#print axioms QualiaAbstractionV5.decodeEven_two_mul_add_one
#print axioms QualiaAbstractionV5.decodeEven_negCode
#print axioms QualiaAbstractionV5.decodeEven_joinCode
#print axioms QualiaAbstractionV5.V5Set_ext
#print axioms QualiaAbstractionV5.v5Num_inj
#print axioms QualiaAbstractionV5.v5Join_logic_rem
#print axioms QualiaAbstractionV5.v5Boolean_partOf_antisymm
#print axioms QualiaAbstractionV5.v5BooleanModel_derivedX_eq
#print axioms QualiaAbstractionV5.intermediate_part_can_be_local_isQ

-- Part 4: Goal 2 — 4-Theorem Verdict (Isomorphism Barrier, Symmetry Breaking, & Independence Pair)
#print axioms QualiaAbstractionV5.v5_iso_inj
#print axioms QualiaAbstractionV5.v5_iso_map_derivedX
#print axioms QualiaAbstractionV5.v5_iso_preserves_Abs
#print axioms QualiaAbstractionV5.v5_iso_preserves_FalsifierS
#print axioms QualiaAbstractionV5.v5_iso_preserves_IsRealInX
#print axioms QualiaAbstractionV5.v5_iso_preserves_IsQ
#print axioms QualiaAbstractionV5.v5_iso_preserves_IsTotalQ
#print axioms QualiaAbstractionV5.v5_iso_preserves_IsCompleteInX
#print axioms QualiaAbstractionV5.v5_iso_preserves_SurvivesPartial
#print axioms QualiaAbstractionV5.v5_iso_preserves_SurvivesIntact
#print axioms QualiaAbstractionV5.v5_iso_preserves_all
#print axioms QualiaAbstractionV5.v5_phenomenal_physical_iso_indistinguishable
#print axioms QualiaAbstractionV5.v5_non_iso_separation_necessary
#print axioms QualiaAbstractionV5.plain_auto_v5_preserves_Abs
#print axioms QualiaAbstractionV5.plain_auto_v5_preserves_IsRealInX
#print axioms QualiaAbstractionV5.plain_auto_v5_fixes_X
#print axioms QualiaAbstractionV5.v5_not_homogeneous_inX
#print axioms QualiaAbstractionV5.optInt_has_exterior_and_comp_exterior
#print axioms QualiaAbstractionV5.optInt_homogeneous_inX
#print axioms QualiaAbstractionV5.option_int_homogeneous_refuted_purely_by_symmetry
#print axioms QualiaAbstractionV5.anti_illusionist_grounding_refutes_zombie
#print axioms QualiaAbstractionV5.anti_illusionist_grounding_forces_immediate_X
#print axioms QualiaAbstractionV5.functional_illusion_v5_consistent
#print axioms QualiaAbstractionV5.phenomenal_grounded_v5_consistent
#print axioms QualiaAbstractionV5.anti_illusionist_grounding_independent_of_v5

-- =============================================================================
-- v0.6: QualiaAbstractionV6 (VerifiableSystem with Piece #3 Undecidable Exterior,
--       Cardinality-Free Breuer–Wolpert / Lawvere Self-Verification Impossibility,
--       Dawn Synthesis Dilemma vs. Physicalist Escapes, & Two-Sided FalsifierS
--       Falsifiability with Anesthesia Correlation Non-Sufficiency —
--       100% Public Theorems, 0 Private Theorems)
-- =============================================================================

-- Section 1: VerifiableSystem & Piece #3 Independence
#print axioms QualiaAbstractionV6.abs_ne
#print axioms QualiaAbstractionV6.abs_asymm
#print axioms QualiaAbstractionV6.abs_inX
#print axioms QualiaAbstractionV6.abs_trans_v6
#print axioms QualiaAbstractionV6.exterior_cannot_be_expressed
#print axioms QualiaAbstractionV6.exterior_cannot_express
#print axioms QualiaAbstractionV6.exterior_cannot_be_handled_from_inX
#print axioms QualiaAbstractionV6.complete_origin_unique
#print axioms QualiaAbstractionV6.L_cannot_be_complete_origin
#print axioms QualiaAbstractionV6.complete_origin_ne_L
#print axioms QualiaAbstractionV6.complete_origin_abstracts_L
#print axioms QualiaAbstractionV6.complete_origin_triggers_S_on_parts
#print axioms QualiaAbstractionV6.complete_origin_no_falsifierS
#print axioms QualiaAbstractionV6.absPathV6_implies_abs
#print axioms QualiaAbstractionV6.no_abs_cycle_v6
#print axioms QualiaAbstractionV6.emptyExteriorModel_has_no_exterior
#print axioms QualiaAbstractionV6.emptyExteriorModel_true_is_complete
#print axioms QualiaAbstractionV6.emptyExteriorModel_has_completeX
#print axioms QualiaAbstractionV6.nonEmptyExteriorModel_has_exterior
#print axioms QualiaAbstractionV6.nonEmptyExteriorModel_some_true_is_complete
#print axioms QualiaAbstractionV6.nonEmptyExteriorModel_has_completeX
#print axioms QualiaAbstractionV6.exterior_existence_independent

-- Section 2: Cardinality-Free Breuer–Wolpert / Lawvere Self-Verification Impossibility
#print axioms QualiaAbstractionV6.lawvere_no_total_self_verification
#print axioms QualiaAbstractionV6.no_surjective_mechanical_verifier
#print axioms QualiaAbstractionV6.breuer_wolpert_no_total_self_verification
#print axioms QualiaAbstractionV6.no_complete_internal_prop_verifier
#print axioms QualiaAbstractionV6.no_complete_internal_query_verifier
#print axioms QualiaAbstractionV6.finite_physical_universe_cannot_self_verify
#print axioms QualiaAbstractionV6.countable_universe_cannot_self_verify
#print axioms QualiaAbstractionV6.uncountable_universe_cannot_self_verify

-- Section 3: Dawn Synthesis Dilemma vs. Physicalist Escapes & Frontier 1 Independence
#print axioms QualiaAbstractionV6.mechanical_only_refutes_total_self_verification
#print axioms QualiaAbstractionV6.excluding_nonmechanical_breaks_complete_X
#print axioms QualiaAbstractionV6.complete_X_with_self_verification_refutes_mechanical_only
#print axioms QualiaAbstractionV6.dawn_synthesis_incompatibility
#print axioms QualiaAbstractionV6.dawn_synthesis_three_way_incompatibility
#print axioms QualiaAbstractionV6.noCompleteXPhysicalistModel_no_completeX
#print axioms QualiaAbstractionV6.physicalist_escape_model_consistent
#print axioms QualiaAbstractionV6.nonmechanical_completeX_model_consistent
#print axioms QualiaAbstractionV6.completeX_without_self_verification_consistent
#print axioms QualiaAbstractionV6.L_requires_complete_X_blocks_physicalist_escape
#print axioms QualiaAbstractionV6.hasCompleteX_independent_of_verifiable_system

-- Section 4: Two-Sided Falsifiability of Candidate Q & Anesthesia Correlation Non-Sufficiency
#print axioms QualiaAbstractionV6.S_triggeredBy_iff_abs
#print axioms QualiaAbstractionV6.S_triggeredBy_implies_falsifierS
#print axioms QualiaAbstractionV6.falsifierS_refutes_Q_as_complete_X
#print axioms QualiaAbstractionV6.falsifierS_exists_refutes_Q_as_complete_X
#print axioms QualiaAbstractionV6.exterior_cannot_trigger_S
#print axioms QualiaAbstractionV6.anesthesiaExterior_coOff
#print axioms QualiaAbstractionV6.anesthesiaExterior_condA
#print axioms QualiaAbstractionV6.anesthesiaExterior_not_condB
#print axioms QualiaAbstractionV6.anesthesiaExterior_not_S
#print axioms QualiaAbstractionV6.anesthesiaExterior_Q_complete
#print axioms QualiaAbstractionV6.anesthesiaInternal_coOff
#print axioms QualiaAbstractionV6.anesthesiaInternal_condA
#print axioms QualiaAbstractionV6.anesthesiaInternal_not_condB
#print axioms QualiaAbstractionV6.anesthesiaInternal_not_S
#print axioms QualiaAbstractionV6.anesthesiaInternal_both_abstract_L
#print axioms QualiaAbstractionV6.anesthesia_correlation_does_not_trigger_S
#print axioms QualiaAbstractionV6.qualiaRefuted_topX_is_complete
#print axioms QualiaAbstractionV6.qualiaRefuted_candQ_abstracts_L
#print axioms QualiaAbstractionV6.qualiaRefuted_S_triggered
#print axioms QualiaAbstractionV6.qualiaRefuted_candQ_not_complete
#print axioms QualiaAbstractionV6.Q_is_genuinely_falsifiable_by_S

-- Section 5: Structural Physicalism Trilemma (v0.6.1)
#print axioms QualiaAbstractionV6.trilemma_branch1_strong_physicalism_refuted
#print axioms QualiaAbstractionV6.trilemma_branch2_exterior_cannot_trigger_S
#print axioms QualiaAbstractionV6.trilemma_branch3_tool_of_L_cannot_trigger_S
#print axioms QualiaAbstractionV6.physicalism_trilemma_necessary_path
#print axioms QualiaAbstractionV6.physicalism_trilemma_master
#print axioms QualiaAbstractionV6.qualiaRefuted_topX_satisfies_necessary_path

-- v0.7 additions by Yeobaek (OpenAI Codex, AI)
-- Policies, prediction, and realization under a fixed observation
#print axioms QualiaAbstractionV7.policy_implies_common_action
#print axioms QualiaAbstractionV7.achievable_iff_common_action
#print axioms QualiaAbstractionV7.same_observation_common_action
#print axioms QualiaAbstractionV7.achievable_of_refinement
#print axioms QualiaAbstractionV7.predictable_values_agree
#print axioms QualiaAbstractionV7.predictable_iff_constant
#print axioms QualiaAbstractionV7.recoverable_iff_injective
#print axioms QualiaAbstractionV7.one_light_initially
#print axioms QualiaAbstractionV7.initial_not_predictable
#print axioms QualiaAbstractionV7.left_guarantees_equal
#print axioms QualiaAbstractionV7.count_after_left_not_predictable
#print axioms QualiaAbstractionV7.coarse_blackout_impossible
#print axioms QualiaAbstractionV7.finer_blackout_possible

-- What a record settles and what changes with additional evidence
#print axioms QualiaEvidenceV7.no_support_no_verdict
#print axioms QualiaEvidenceV7.disagreement_blocks_verdict
#print axioms QualiaEvidenceV7.extend_supported
#print axioms QualiaEvidenceV7.derived_record_iff
#print axioms QualiaEvidenceV7.left_alone_insufficient
#print axioms QualiaEvidenceV7.same_alone_insufficient
#print axioms QualiaEvidenceV7.paired_sufficient
#print axioms QualiaEvidenceV7.unseen_label_underdetermined

-- Global prediction and settled answers at every supported reading
#print axioms QualiaBridgeV7.predictable_iff_all_seen_settle
