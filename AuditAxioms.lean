import QualiaAbstraction

open QualiaAbstraction

-- Core Positive Theorems
#print axioms abs_ne
#print axioms expr_refutes_reverse_abs
#print axioms abs_asymm
#print axioms falsifierS_refutes_real
#print axioms real_iff_not_falsifierS
#print axioms not_isQ_L
#print axioms bottom_not_isQ
#print axioms contrapositive_exterior_falsification
#print axioms conditional_X_isQ
#print axioms not_expr_reverse_insufficient_witness

-- Consistency Model (toySystem)
#print axioms toy_q_isQ
#print axioms toy_q_isReal
#print axioms toy_q_no_falsifier
#print axioms toy_zero_passes_1_and_2
#print axioms toy_zero_not_isQ
#print axioms toy_zero_not_isReal
#print axioms toy_out_unrelated
#print axioms toy_out_isReal
#print axioms toy_out_not_isQ
#print axioms toy_refutes_theorem7_premise

-- Formal Negative Results (Codex Audit Formalized)
#print axioms twoBitComp_ne
#print axioms twoBitComp_involutive
#print axioms twoBitCircuit_isQ
#print axioms twoBitCircuit_isReal
#print axioms twoBitCircuit_no_falsifier
#print axioms twoBitCircuit_satisfies_all_criteria
#print axioms chain_b_isQ
#print axioms chain_b_falsifierS
#print axioms chain_b_not_isReal
#print axioms falsifierS_does_not_refute_isQ
#print axioms independence_2x2_single_model
#print axioms independence_2x2
#print axioms multiQ_extensional_equiv
#print axioms multiQ_non_unique
#print axioms cycle3_no_real
