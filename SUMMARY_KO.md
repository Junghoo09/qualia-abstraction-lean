# Qualia Abstraction Axioms in Lean 4 — 한국어 요약 (v0.4)

- **제목:** Qualia Abstraction Axioms in Lean 4: v0.2 부정 결과 대조군, v0.3 전체계 복원, v0.4 무한 비순환 체계·동형 불변성·자기동형 대칭 깨짐
- **저자:** Junghoo Huh (Independent Researcher)
- **형식 검증 환경:** 순수 Lean 4.16.0 Core (`Init` 전용, 외부 라이브러리 0개, `sorryAx` 0개, GitHub Actions 실제 커널 컴파일 검증)
- **모듈 구성 (총 128개 공개 정리 검증 완료):**
  - [`QualiaAbstraction.lean`](./QualiaAbstraction.lean) — **v0.2 (원형 보존):** 최소 관계 공리계 + v0.1 감사 반례의 기계 증명 (**35개 정리**)
  - [`QualiaAbstractionV3.lean`](./QualiaAbstractionV3.lean) — **v0.3 (원형 보존):** 전체계(`TotalSystem`) 공리 복원 (**26개 정리**)
  - [`QualiaAbstractionV4.lean`](./QualiaAbstractionV4.lean) — **v0.4 (신규):** 무한 매장(`InfiniteTotalSystem`), 유한 회로 전면 배제, 임의 길이 순환 차단, 절제 공리 보강, 영역 제한 실재성(`IsRealInX`), 동형 불변성 및 자기동형 대칭 깨짐 (**67개 정리**)
- **외부 적대적 감사 원문 (무편집 보존):** [v0.1](./codex_audit_report.md) · [v0.3](./codex_audit_report_v3.md) · [v0.4](./codex_audit_report_v4.md)

---

## 1. v0.2 → v0.3 → v0.4 투명한 진화 경과

이 저장소는 **"의식(Qualia)을 해결했다"**고 주장하지 않습니다. 각 버전의 소스 코드와 외부 적대적 감사 보고서를 한 글자도 지우지 않고 보존하면서, **어떤 공리를 추가하면 어떤 반례가 수학적으로 죽고, 그럼에도 어떤 반례와 본질적 한계가 살아남는지**를 Lean 4.16.0 커널로 정직하게 검증합니다.

---

## 2. v0.4 핵심 형식 성과 (`QualiaAbstractionV4.lean`, 67개 정리)

### 목표 1 — 유한 회로·스타 게이트·순환·외부 실재 누수·`¬ Expr` 자명 절제 차단

1. **순수 Lean 4 Core 비둘기집 원리 & 모든 유한 모델/회로 배제:**
   - `InfiniteTotalSystem`은 논리 `L` 아래 `InX` 내부로의 단사 매장 `code : Nat → Obj` (`code_in_X`, `code_ne_X`, `code_inj`, `L_abstracts_code`)을 요구함.
   - `no_inj_nat_to_fin`: 외부 라이브러리 없이 `n`에 대한 귀납법으로 $\neg \exists f : \mathbb{N} \hookrightarrow \mathrm{Fin}\, n$을 증명.
   - `no_inj_to_fin_of_v4` / `no_finite_model_of_v4`: 임의의 유한 타입 `Fin n`(및 `Fin n`으로 단사 매장되는 모든 유한 타입)은 `InfiniteTotalSystem`이 될 수 없음.
   - `no_2bit_circuit_model_of_v4`: v0.2 부분 2비트 LUT와 v0.3 `completeTwoBitStar` (`Bool × Bool`)를 모두 영구 배제.
   - `no_kbit_circuit_model_of_v4`: 임의의 비트 폭 $k$에 대해 모든 유한 $k$-비트 조합논리 상태공간(`Fin k → Bool`)을 배제.
2. **추상화의 엄격한 추이성(`abs_trans`) & 임의 길이 유한 순환 차단:**
   - `no_cycle2`, `no_cycle3`, 귀납적 경로 `AbsPath` 기반 `absPath_implies_abs` 및 `no_abs_cycle`을 증명하여 v0.3의 내부 3-사이클(`L → B → C → L`)과 임의 길이 유한 `Abs`-순환을 전면 차단.
3. **절제(`SurvivesWithout`) 공리 강화:**
   - 자기 제거 생존 금지(`no_self_survival`)와 의존성 추이성(`dep_trans`)을 추가하고, `trivial_not_expr_fails_ablation`으로 `¬ Expr a a`인 모델에서 v0.3의 `fun a u => ¬ Expr u a`가 탈락함을 명시 증명.
   - `code_depends_on_L_and_X`: 모든 `code n`이 제거 테스트에서 `L`과 `X` 모두에 의존함을 증명.
4. **영역 제한 실재성(`IsRealInX`) & 중간층 `X → B → L` 정직한 분석:**
   - `IsRealInX a := InX a ∧ ∀ u, ¬ Abs u a`로 외부 `.ext`의 `IsReal` 누수를 차단(`exterior_not_isRealInX`)하고, `unique_real_in_X`, `isRealInX_iff_X`, `global_isRealInX_and_isQ_iff_X`를 증명.
   - **정직한 반례 증인(`intermediateBridgeModel`):** `X → B → L → code n` 모델을 직접 구성해 `intermediate_bridge_isQ_and_falsified` (`IsQ B ∧ FalsifierS B ∧ ¬ IsRealInX B`)를 증명함으로써, `IsRealInX` 없이 `IsQ` 단독으로는 중간층을 배제하지 못함을 숨김없이 기록하고, 충분조건 `no_proper_above_L_makes_isQ_iff_X`를 함께 증명.
5. **구성적 무한 무모순성 모델 (`infiniteTotalModel`):**
   - `InfObj := originX | logicL | code (n : Nat) | ext`로 v0.4 공리계 전체의 상대적 무모순성을 입증.

### 목표 2 — `X = Q` (현상적 전체) vs `X = P_total` (물리적 전체) 정직한 정면승부

1. **구조적 동형 불변성 정리 (`SystemIso`, `iso_preserves_all_predicates`, `non_iso_separation_necessary`):**
   - `IsRealInX`, `FalsifierS`, `IsQ`, `IsCompleteInX`가 `SystemIso` 아래 100% 불변임을 증명.
   - 명시적 무한 모델 `phenomenalTotalInfModel`(`Q`)과 `physicalTotalInfModel`(`P_total`) 사이의 `SystemIso`(`phenomenalPhysicalIso`)를 직접 구성하여, **동형 불변인 순수 관계 술어만으로는 동형인 `{Q, P_total}` 중 하나만 배제할 수 없으며, 분리를 위해서는 진정한 비동형 구조 불변량이 필요함**을 Lean 4 내부에서 증명.
2. **비순환적 자기동형 대칭 깨짐 (`PlainRelAuto`, `plain_auto_fixes_X`, `automorphism_transitivity_refutes_total_system`):**
   - `toFun X = X`를 가정하지 않고 오직 `(InX, Expr)`만 보존하는 무표지 관계 자기동형 `PlainRelAuto`를 정의.
   - 모든 `(InX, Expr)` 자기동형이 반드시 `X`를 고정함(`plain_auto_fixes_X`)을 비순환적으로 증명하고, `InX` 위에서 자기동형이 추이적으로 작용하는 완전 균질/관찰자-중립 대칭 공간(`IsHomogeneousInX`)은 `InfiniteTotalSystem`이 될 수 없음을 증명(`automorphism_transitivity_refutes_total_system`).
   - 구체적 예시로 무한·비순환·추이적·평행이동 불변 정수 순서 `(Int, True, <)` 배제(`homogeneous_int_order_cannot_be_total_system`)를 제시. *(단, 비균질 물리 우주 전체 `P_total`은 여전히 유일 루트를 고정하므로 살아남음을 정직하게 명시.)*

---

## 3. 외부 적대적 감사 v0.4 결과 요약 ([`codex_audit_report_v4.md`](./codex_audit_report_v4.md), 무편집 원문)

외부 심판(`Player ≠ Referee`)이 커밋 `bb50b19`의 `QualiaAbstractionV4.lean`을 냉혹하게 감사한 결과는 다음과 같습니다.

### 통과한 성과 (🟢 Pass)
- **Lean 4.16.0 커널 검증:** 총 128개 공개 정리(v0.2 35 + v0.3 26 + v0.4 67)가 `AuditAxioms.lean`과 정확히 일치하며 `sorryAx` 0개.
- **모든 유한 대상 영역 및 유한 $k$-비트 상태공간 완전 배제:** v0.2 부분 LUT, v0.3 완전 2비트 스타 회로, 모든 `Fin n` 및 `Fin k → Bool` 모델 배제 성공.
- **임의 길이 유한 `Abs` 순환 배제** 및 **외부 `.ext`의 `IsRealInX` 분류 누수 차단** 성공.
- **구조적 동형 불변성(`SystemIso`, `non_iso_separation_necessary`)** 및 **비순환적 자기동형 `X` 고정(`PlainRelAuto`, `plain_auto_fixes_X`, `automorphism_transitivity_refutes_total_system`)**은 유효한 수학적 정리로 통과.

### 여전히 뚫린 킬샷 및 한계 (🔴 Kill-Shot / 🟡 Caveat)
1. **무한 비현상적 반례의 대거 생존 (Kill-Shot):** 지배적 루트 `X`, 별개 `L`, `L` 아래 가산 무한 원소를 가진 임의의 엄격 부분순서에 고립 외부 `E`, `Handle := False`, 상수 함수 `val := fun _ => X`, `W a u := a ≠ u ∧ ¬ A u a`를 부여하면 v0.4의 17개 공리와 `∀ a, IsQ a ↔ a = X`를 모두 통과함. 정적 무한 스타 그래프, 순서수 $\omega + 2$, 무제한 카운터, 정지한 튜링 머신 구성 공간, 이진 문자열 집합, PA 구문 정적 그래프, `physicalTotalInfModel`(`X = P_total`) 등이 모두 살아남음.
2. **수정된 절제 자동 확장 (Kill-Shot):** `W a u := a ≠ u ∧ ¬ Abs u a`가 나머지 공리를 만족하는 *모든* 모델에 자동으로 `no_self_survival`, `dep_trans`, `abs_implies_removal_dep`를 충족시킴(또한 자기고리 `Expr a a`를 넣으면 원래 `¬ Expr u a`도 부활). 즉, 관계적 절제 공리만으로는 독립적인 인과 개입 의미론이 강제되지 않음.
3. **기수 제약만의 `code : Nat → Obj` (Kill-Shot):** `code`의 단사성은 `L` 아래 가산 무한 기수($\ge \aleph_0$)만 강제할 뿐, 덧셈·곱셈·증명가능성·대각화 등 실제 괴델 산술 구조를 강제하지 않음.
4. **기타 구조적 한계:** `total_abstracts_parts`의 Star-Root 사전 강제 잔존, `IsQ` 단독으로는 무한 개의 중간층 오탐(`X → Bₙ → L`) 허용, 무한 하강 `Abs`-사슬 허용(정초성 부재), 그리고 `homogeneous_int_order_cannot_be_total_system`의 `all_inX` 가정이 `comp_X_exterior`와 이미 직접 충돌하여 과잉결정됨(외부 `E`를 분리한 `Int ⊔ {E}`가 더 깨끗한 대조군).
5. **Codex v0.4 최종 판결:** 🟢 무한 루트 엄격 부분순서·유한 불가능성·관계 자기동형 대칭에 관한 조건부 형식 이론으로는 **Pass**; 🔴 독립적 인과 절제·괴델 산술 내장·현상적 의식과 비현상적 전체의 온톨로지적 분리 이론으로서는 **Kill-Shot**.

---

## 4. AI 활용 고지

- 공리계 원안 설계 및 연구 방향은 저자(Junghoo Huh)가 수행했으며, Lean 4 형식화·CI 검증·외부 적대적 감사 실행에 AI 도구를 활용했습니다. 모든 수학적 정리는 Lean 4.16.0 커널이 직접 검증했습니다.
