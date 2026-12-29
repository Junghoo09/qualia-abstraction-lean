# Qualia Abstraction Axioms in Lean 4 — 한국어 요약 (v0.2)

- **제목:** Qualia Abstraction Axioms in Lean 4: Directional Abstraction, Non-Circular Falsification, and a 2-Bit Circuit Impossibility Result
- **저자:** Junghoo Huh (Independent Researcher)
- **성격:** 형식 논리 및 부정 결과 노트 (Formal Logic & Negative-Result Note)
- **형식 검증 환경:** 순수 Lean 4 Core (`Init` 전용, 외부 라이브러리 0개, `sorryAx` 0개, GitHub Actions 실제 커널 컴파일 검증)

---

## 1. 이 저장소가 증명하는 것과 증명하지 않는 것

이 프로젝트는 **"의식(Qualia)을 해결했다"**거나 **"의식 탐지기를 만들었다"**고 주장하지 않습니다.  
대신, 최소한의 단방향 추상화 공리계(`System`)로 감각질 후보 술어(`IsQ`)와 근원성(`IsReal`), 반증 신호(`FalsifierS`)를 정의했을 때 **어디까지가 논리적으로 성립하고 어디에서 구조적으로 붕괴하는지**를 Lean 4 커널로 양면 모두 기계 증명합니다.

- **긍정적 구조 정리 (Positive Properties):**
  1. `abs_ne`: 단방향 추상화 `Abs a b := Expr a b ∧ ¬ Expr b a`만으로 `a ≠ b`가 자동 유도됨.
  2. `expr_refutes_reverse_abs` / `abs_asymm`: 엄격한 비대칭성.
  3. `falsifierS_refutes_real` / `real_iff_not_falsifierS`: 반증 신호 `FalsifierS q := ∃ u, Abs u q`는 `IsReal q`와 정확히 상보적이며(`IsReal q ↔ ¬ FalsifierS q`) `IsReal q`를 반증함.
  4. `not_isQ_L`, `bottom_not_isQ`: 지정된 논리 객체 `L`과 나가는 추상화 화살표가 없는 바닥 객체(`IsBottom`)는 `IsQ`를 만족할 수 없음.
  5. `contrapositive_exterior_falsification`, `conditional_X_isQ`: 고전논리 기반 대우 명제 귀결. *(주의: `conditional_X_isQ`는 유일성 정리가 아니며, 전제 `∀ u, ¬ IsQ u → ¬ IsReal u`의 단순 대우 적용임.)*
  6. `not_expr_reverse_insufficient_witness`: `¬ Expr q u`만으로는 `Abs u q`가 도출되지 않음.
  7. `toySystem`: 4원소 유한 모델 `{q, l, zero, out}`로 공리계 전체의 무모순성을 입증하고, 동시에 `out`이 정리 7의 전제를 반박함(`toy_refutes_theorem7_premise`)을 증명.

- **형식 부정 결과 (Formal Negative Results — Codex 적대적 감사의 핵심 반례를 Lean 4에 직접 형식화):**
  1. **2비트 조합논리회로 불가능성 정리 (`twoBitCircuitSystem`, `Bool × Bool`):**  
     기억·상태·학습이 전혀 없는 2비트 조합 조회표 `Expr(a, z) := (a == 00) ∧ (z == 01)`와 비트 반전 보수 `Comp(x) := ¬x`만으로 `IsQ`, `IsReal`, `¬ FalsifierS`가 **동시에** 성립하며, 심지어 비반사성(`Comp x ≠ x`)과 대합성(`Comp (Comp x) = x`)까지 만족함(`twoBitCircuit_satisfies_all_criteria`). 즉, 현재 공리계는 단순 조합논리회로와 의식 있는 주체를 구별하지 못함.
  2. **`FalsifierS`와 `IsQ`의 양립 가능성 (`chainCircuitSystem`):**  
     `10 → 00 → 01` 사슬에서 `IsQ (00) ∧ FalsifierS (00)`가 동시에 성립함(`falsifierS_does_not_refute_isQ`). 즉 `FalsifierS`는 `IsReal`을 반증하지만 `IsQ` 자체를 반증하지 못함.
  3. **2×2 논리적 독립성 정리 (`quadrantSystem`, `independence_2x2_single_model`, `independence_2x2`):**  
     `(IsQ, IsReal)`의 네 조합 `(T,T)`, `(T,F)`, `(F,T)`, `(F,F)`가 **단일 4원소 모델** 안에서 동시에 실현됨. 이는 `IsQ`와 `IsReal`이 정의상 비순환적으로 분리되었음과 동시에, 둘을 연결하는 추가 이론 없이는 어느 방향의 함의도 도출되지 않음을 입증함.
  4. **외연적 동치 하의 비유일성 (`multiQSystem`, `multiQ_non_unique`):**  
     `∀ x, IsReal x ↔ IsQ x`를 만족하는 모델에서도 서로 다른 두 객체 `(00)`과 `(11)`이 모두 `IsReal ∧ IsQ`를 만족함.
  5. **3-사이클 실재 부재 (`cycle3System`, `cycle3_no_real`):**  
     `a → b → c → a` 순환 모델은 모든 공리를 만족하지만 `IsReal` 객체가 단 하나도 존재하지 않음.

---

## 2. 선행 철학·형식 연구와의 맥락

이 2비트 회로 불가능성 결과는 순수 관계적·구조적 공리만으로 일인칭 의식이나 표상을 고정하려는 시도가 부딪히는 잘 알려진 구조적 한계와 맞닿아 있습니다.

- **Hilary Putnam (1988), *Representation and Reality*** ("Putnam's rock" / 사소성 논증): 충분히 약한 관계적 매핑만 요구하면 임의의 물리계도 유한 상태 기계를 구현하는 것으로 해석될 수 있음.
- **David J. Chalmers (1996), *The Conscious Mind***: 조합 상태 오토마타(CSA)와 구조·기능적 기술과 현상적 의식 사이의 설명 간극(Hard Problem).
- **Scott Aaronson (2014), "Why I Am Not An Integrated Information Theorist (or, The Unconscious Expander)"**: 단순 논리 게이트 격자나 익스팬더 그래프가 통합정보이론(IIT)의 구조적 지표($\Phi$)에서 높은 점수를 받는 반례 구조.

---

## 3. AI 활용 및 적대적 감사 고지 (AI Assistance & Audit Disclosure)

- 공리계 초안 설계 및 연구 방향은 저자(Junghoo Huh)가 수행했으며, Lean 4 코드 형식화 및 리팩터링에 AI 코딩 도구의 지원을 받았습니다.
- v0.1에 대해 독립적인 적대적 감사(`Player ≠ Referee`)를 외부 AI 모델(Codex)로 수행했고, 그 무편집 보고서 전문을 [codex_audit_report.md](./codex_audit_report.md)에 그대로 공개했습니다.
- v0.2는 감사에서 지적된 치명적 반례들을 회피하지 않고 Lean 4 정리로 직접 편입한 뒤, GitHub Actions에서 실제 Lean 4 커널로 빌드 및 `#print axioms` 검증을 수행합니다.
