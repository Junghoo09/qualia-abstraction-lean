# Qualia Abstraction Axioms in Lean 4 — 한국어 요약 (v0.3)

- **제목:** Qualia Abstraction Axioms in Lean 4: From Minimal Relational Negative Results (v0.2) to Restored Total-System Axioms (v0.3)
- **저자:** Junghoo Huh (Independent Researcher)
- **성격:** 형식 논리, 부정 결과 대조군(v0.2), 및 전체계(Total System) 공리 복원 형식화(v0.3)
- **형식 검증 환경:** 순수 Lean 4.16.0 Core (`Init` 전용, 외부 라이브러리 0개, `sorryAx` 0개, GitHub Actions 실제 커널 컴파일 검증)
- **모듈 구성:**
  - [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) — **v0.2 (원형 보존):** 최소 관계 공리계 + Codex v0.1 감사 반례의 기계 증명 (35개 정리)
  - [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) — **v0.3 (신규 통합):** 누락되었던 12/12 전체계(`TotalSystem`) 공리 복원 + 정직한 미해결 경계선 명시 (26개 정리)

---

## 1. 투명한 경과 고지: 왜 v0.1/v0.2가 뚫렸고, v0.3은 무엇을 복원했는가?

이 저장소는 **"의식(Qualia)을 해결했다"**고 주장하지 않습니다. 대신 **어떤 공리를 빼면 무엇이 무너지고(v0.2), 어떤 공리를 복원하면 무엇이 닫히며, 그래도 여전히 남는 한계는 무엇인가(v0.3)**를 Lean 4 커널로 정직하게 대조 검증합니다.

### v0.1 / v0.2가 2비트 부분 회로·복수 실재·3-사이클 반례를 허용한 이유

v0.1의 AI 보조 형식화 과정에서는 저자의 원래 설계 중 핵심이었던 다음 네 가지 공리가 누락되어, `X`가 `Obj` 안의 임의의 한 점으로만 취급되었습니다.

1. **전체계 추상화 공리 (`total_abstracts_parts`):** `∀ a, InX a → a ≠ X → Abs X a` — `X`는 그래프의 임의 노드가 아니라, 내부의 모든 진부분(`a ≠ X`)을 단방향 추상화하는 **전체계(Total System)**임.
2. **`X ∪ Xᶜ` 엄격한 외부 분리 (`InX`, `comp_X_exterior`, `inX_no_handle_exterior`, `exterior_no_abs_inX`):** `Comp X`는 100% 외부 `Xᶜ`(`¬ InX`)에 놓이며, `X` 내부는 `Xᶜ`를 다룰 수 없고 `Xᶜ`는 `X` 내부를 단방향 추상화할 수 없음.
3. **계 내부 완전성 (`IsCompleteInX`):** `X` 내부에서의 자기완전성 명제.
4. **제거·절제 의존성 (`SurvivesWithout`, `abs_implies_removal_dep`):** 단방향 추상화 `u → a`는 `u` 제거 시 `a`가 존속하지 못하고(`¬ SurvivesWithout a u`), `a` 제거 시 `u`는 존속하는(`SurvivesWithout u a`) 비대칭 의존성을 요구함.

이 네 공리가 빠진 상태였기 때문에 v0.1은 외부 적대적 감사([codex_audit_report.md](./codex_audit_report.md))에서 2비트 부분 조회표, 복수 실재, 3-사이클, 2×2 독립성 반례에 의해 정확히 격파되었습니다. v0.2는 이를 숨기지 않고 [`QualiaAbstraction.lean`](./QualiaAbstraction.lean)에 부정 정리로 직접 형식화했으며, v0.3에서도 역사적 대조군으로 그대로 보존합니다.

---

## 2. v0.3 복원 정리 목록 (`QualiaAbstractionV3.lean`, 26개 정리)

1. **계 내부 근원 유일성 (`unique_real_in_X`, `no_two_reals_in_X`, `exists_real_in_X`):**
   - `InX a ∧ IsReal a → a = X`. `X` 내부에서는 `X` 자신이 **유일한 `IsReal` 근원**이며, v0.2의 복수 실재(`multiQSystem`) 및 3-사이클(`cycle3System`) 반례가 `X` 내부에서 성립할 수 없음.
2. **모든 진부분의 보편 반증 (`proper_part_falsified_by_S`, `proper_part_not_isReal`):**
   - 논리 객체 `L`, 피자, CPU, 2비트 게이트, 단일 픽셀 등 `X` 내부의 모든 진부분 `a ≠ X`는 반드시 반증 신호 `FalsifierS a`를 발동하고 `¬ IsReal a`가 됨.
3. **논리 `L` 배제 및 `X`의 `IsQ` 자동 통과 (`X_abstracts_L`, `L_not_isReal`, `L_not_isQ`, `X_isQ`):**
   - `X`는 `L`을 단방향 추상화하며 `IsQ`의 세 조건(`val X = X`, `¬ Handle X (Comp X)`, `Abs X L`)을 모두 만족함.
4. **v0.2 2비트 부분 조회표 반례 차단 (`two_bit_partial_lut_fails_total_system`):**
   - v0.2의 부분 조회표 `Expr(a, z) := (a = (false,false)) ∧ (z = (false,true))`는 `total_abstracts_parts`를 만족할 수 없음을 기계 증명.
5. **계 내부 완전성 및 대우 기반 외부 반증 (`X_is_complete_in_X`, `proper_part_incomplete_in_X`, `contrapositive_L_handles_comp_refutes_eq_X`):**
   - `X`는 `X` 내부에서 완전하며 모든 진부분은 불완전함. 또한 `L`이 `Comp q`를 다룰 수 있다면(`Handle L (Comp q)`), 대우에 의해 `q ≠ X`임.
6. **제거·절제 테스트 (`ablation_survival_refutes_abs`, `proper_part_removal_dep_on_X`):**
   - `q`가 `u` 없이도 존속한다면(`SurvivesWithout q u`), `u`는 `q`를 단방향 추상화할 수 없음(`¬ Abs u q`). 무관한 잡음 회로를 제거.
7. **구성적 무모순성 모델 (`totalToyModel`):**
   - 4원소 유한 모델 `{totalX, logicL, part, ext}`로 복원된 공리계 전체에 모순이 없음을 입증(`totalToy_X_isReal`, `totalToy_X_isQ`, `totalToy_part_falsified`, `totalToy_part_not_isReal`).
8. **정직한 미해결 경계선 (`physicalTotalModel`, `physicalTotal_also_valid`):**
   - 유일 근원 `X`의 이름표를 현상적 전체계 `Q` 대신 **물리 우주 전체계 `P_total`**로 바꾼 모델도 `TotalSystem`의 모든 공리를 완전히 동일하게 만족함. 즉, v0.3은 모든 진부분·사이클·복수 실재 반례를 정리하지만, **순수 관계 공리만으로는 `X = Q`와 `X = P_total`이 구조적으로 동형**이라는 철학적 최전선은 여전히 남아 있음을 정직하게 증언함.

---

## 3. 역사적 대조군: v0.2 부정 결과 (`QualiaAbstraction.lean`, 35개 정리)

v0.2 코드는 수정 없이 그대로 유지되며 CI에서 v0.3과 함께 매번 컴파일 및 `#print axioms` 감사됩니다.

- `twoBitCircuit_satisfies_all_criteria`: 최소 `System`에서는 2비트 부분 조합논리회로가 `IsQ ∧ IsReal ∧ ¬ FalsifierS`를 통과함.
- `falsifierS_does_not_refute_isQ`: 사슬 모델 `10 → 00 → 01`에서 `IsQ ∧ FalsifierS` 동시 성립.
- `independence_2x2_single_model` / `independence_2x2`: `(IsQ, IsReal)` 4가지 조합이 단일 4원소 모델에서 모두 실현됨.
- `multiQ_non_unique` / `cycle3_no_real`: `IsReal ↔ IsQ` 가정 하 복수 근원 존재 및 3-사이클 실재 부재.

---

## 4. AI 활용 및 적대적 감사 고지 (AI Assistance & Audit Disclosure)

- 공리계 원안 설계 및 연구 방향은 저자(Junghoo Huh)가 수행했으며, Lean 4 형식화·CI 구성·공리 감사에 AI 도구의 지원을 받았습니다.
- v0.1 적대적 감사 보고서 원문: [codex_audit_report.md](./codex_audit_report.md)
- v0.3 적대적 재감사 보고서 원문: [codex_audit_report_v3.md](./codex_audit_report_v3.md)
  - **진정으로 개선된 점 (Pass):** `X` 내부 실재 존재·유일성, 전역 `IsReal ∧ IsQ` 유일성(`∀ a, (IsReal a ∧ IsQ a) ↔ a = X`), 실재가 전무한 모델 배제, 내부 2×2 독립성 배제.
  - **Codex가 새로 찾아낸 v0.3 킬샷 (Kill-Shot):**
    1. 기존 v0.2 2비트 부분 LUT도 `InX = {00, 01}`로 택하면 `TotalSystem`을 통과함.
    2. **완전 2비트 스타 회로** `Expr(a,z) = ¬a₁ ∧ ¬a₀ ∧ (z₁ ⊕ z₀)` (`InX = {00, 01, 10}`)가 `TotalSystem`의 모든 공리와 `IsQ`, `IsReal`, `IsCompleteInX`, 전역 `IsReal ∧ IsQ` 유일성까지 통과함.
    3. `total_abstracts_parts`의 Star-Root Fiat(지배적 루트 공리화).
    4. 외부 `.ext`의 `IsReal` 누수 및 `X → B → L, X → L, E` 모델로 전역 2×2 `(IsQ, IsReal)` 독립성·`IsQ ∧ FalsifierS` 복원, 내부 `L → B → C → L` 3-사이클 허용.
    5. `SurvivesWithout a u := ¬ Expr u a` 자동 확장에 의한 제거 테스트 자명화.
    6. 열린 최전선이 `X = Q` vs `X = P_total` 둘로만 좁혀지지 않고 임의의 유한 스타 회로까지 모두 포함함.
