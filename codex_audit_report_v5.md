# Qualia Abstraction v0.5 외부 적대적 수학·논리 재심사 보고서

**최종 판정 — 형식 검증 🟢 Pass / 구조적 강화 🟡 Caveat / 현상적 의식의 독립적 3인칭 식별 🔴 Kill-Shot**

| 감사 대상 | 확인 결과 |
|---|---|
| 저장소 | [Junghoo09/qualia-abstraction-lean](https://github.com/Junghoo09/qualia-abstraction-lean) |
| 대상 버전 | v0.5 |
| 커밋 | [`05f0b776e539b10e896262e31e606e1c02913033`](https://github.com/Junghoo09/qualia-abstraction-lean/commit/05f0b776e539b10e896262e31e606e1c02913033) |
| GitHub Actions | [Run 52558947002](https://github.com/Junghoo09/qualia-abstraction-lean/actions/runs/52558947002) |
| 개별 검증 작업 | [Job 162620736621](https://github.com/Junghoo09/qualia-abstraction-lean/actions/runs/52558947002/job/162620736621) |
| Lean | 4.16.0 |
| 공개 정리 | 224개 |
| v0.5 공개 정리 | 96개 |
| 공개 정리 감사 누락 | 0개 |
| CI 원본 로그의 `sorryAx` 의존 정리 | 0개 |

감사 대상 파일은 다음과 같다.

- [QualiaAbstractionV5.lean](https://github.com/Junghoo09/qualia-abstraction-lean/blob/05f0b776e539b10e896262e31e606e1c02913033/QualiaAbstractionV5.lean)
- [AuditAxioms.lean](https://github.com/Junghoo09/qualia-abstraction-lean/blob/05f0b776e539b10e896262e31e606e1c02913033/AuditAxioms.lean)
- [lean_ci.yml](https://github.com/Junghoo09/qualia-abstraction-lean/blob/05f0b776e539b10e896262e31e606e1c02913033/.github/workflows/lean_ci.yml)
- [codex_audit_report_v4.md](https://github.com/Junghoo09/qualia-abstraction-lean/blob/05f0b776e539b10e896262e31e606e1c02913033/codex_audit_report_v4.md)

이하 행 번호는 별도 표기가 없는 한 `QualiaAbstractionV5.lean` 기준이다.

---

# 0. 형식 감사 범위 검증

## 0.1 감사 방법

로컬 저장소의 HEAD와 지정 커밋의 일치를 확인하였다. Git 커밋 객체에서 직접 원본을 읽어 주석을 제거하고 정리 선언을 집계하였다.

각 정리의 네임스페이스를 포함한 완전한 이름을 `AuditAxioms.lean`의 `#print axioms` 대상과 대조하였다.

GitHub Actions의 실제 작업 로그도 별도로 확보하여 다음 항목을 확인하였다.

1. 체크아웃된 커밋 해시
2. 실제 Lean 실행 버전
3. 전체 라이브러리 빌드 성공 여부
4. 정리별 공리 의존성 출력
5. `sorryAx` 검출 결과

로컬 환경에서는 Lean 실행 파일을 사용할 수 없어 독립적인 재컴파일은 수행하지 못했다. 따라서 커널 실행에 관한 판정은 지정 커밋의 실제 CI 원본 로그에 근거한다.

이 보고서에서 새로 제시하는 수학적 반증과 일반화는 별도 표시가 없는 한 수기 논증이며, 저장소에서 Lean으로 검증된 추가 정리로 간주하지 않는다.

## 0.2 공개 정리와 비공개 정리 전수 집계

### 🟢 Pass — 공개 정리 전수 일치

| 원본 파일 | 공개 `theorem` | `private theorem` | 공개 `lemma` | `private lemma` | 감사 항목 | 공개 누락 |
|---|---:|---:|---:|---:|---:|---:|
| `QualiaAbstraction.lean` | 35 | 0 | 0 | 0 | 35 | 0 |
| `QualiaAbstractionV3.lean` | 26 | 0 | 0 | 0 | 26 | 0 |
| `QualiaAbstractionV4.lean` | 67 | 8 | 0 | 0 | 67 | 0 |
| `QualiaAbstractionV5.lean` | 96 | 0 | 0 | 0 | 96 | 0 |
| **합계** | **224** | **8** | **0** | **0** | **224** | **0** |

추가 대조 결과는 다음과 같다.

| 항목 | 결과 |
|---|---:|
| 전체 명시적 정리 선언 | 232 |
| 공개 정리 집합 크기 | 224 |
| 감사 대상 집합 크기 | 224 |
| 감사 목록 중복 | 0 |
| 공개 정리 중 감사 누락 | 0 |
| 대응하는 공개 정리가 없는 감사 항목 | 0 |
| CI에서 실제 출력된 감사 결과 | 224 |
| v0.5 비공개 정리 | **0** |

따라서 v0.5의 공개 정리 감사율은 정확히 **96/96 = 100%**이다.

전체 저장소의 공개 정리 감사율도 **224/224 = 100%**이다.

다만 비공개 정리까지 포함한 명시적 정리의 직접 감사율은 **224/232 = 96.55%**이다.

### 🟡 Caveat — v0.4 비공개 정리 8개

| 행 | 비공개 정리 |
|---:|---|
| 162 | `lt_of_lt_succ_ne` |
| 171 | `skipAt_ne` |
| 179 | `skipAt_inj` |
| 195 | `eq_rec_inj` |
| 608 | `infExpr_dec` |
| 721 | `bridgeExpr_dec` |
| 955 | `phenomExpr_dec` |
| 958 | `physExpr_dec` |

이들은 개별 `#print axioms` 대상으로 등록되어 있지 않다.

모두 후속 코드에서 참조되는 사실은 확인하였다. 공개 정리의 의존성 감사는 해당 증명에 실제로 포함된 비공개 정리의 공리 의존성도 추적한다.

그러나 이를 비공개 정리 8개 각각에 대한 직접 감사와 동일시할 수는 없다.

**v0.5에서 비공개 정리를 이용해 감사를 회피했다는 증거는 없다.**

---

## 0.3 Lean Core 및 숨겨진 공리 검사

### 🟢 Pass

네 원본 Lean 파일에서 주석을 제거한 뒤 다음 선언 및 우회 수단을 검사하였다.

| 검사 대상 | v0.5 검출 |
|---|---:|
| 명시적 `import` | 0 |
| `prelude` | 0 |
| `sorry` | 0 |
| `sorryAx` | 0 |
| `admit` | 0 |
| 사용자 정의 `axiom` | 0 |
| `unsafe` | 0 |
| `opaque` | 0 |
| `native_decide` | 0 |
| `extern` | 0 |
| `implemented_by` | 0 |
| 사용자 정의 매크로·구문 선언 | 0 |

`lean-toolchain`은 `leanprover/lean4:v4.16.0`으로 고정되어 있다.

`lakefile.toml`에는 외부 수학 라이브러리 의존성이 없으며 네 라이브러리가 기본 빌드 대상으로 등록되어 있다.

CI 원본 로그에서도 다음 실행 환경을 확인하였다.

```text
Lean (version 4.16.0, x86_64-unknown-linux-gnu,
commit 128a1e6b0a82, Release)
```

따라서 **Lean 4.16.0의 기본 `Init` 환경만 사용한다는 주장은 성립한다.**

## 0.4 실제 공리 의존성 분포

GitHub Actions의 `#print axioms` 출력 224건을 직접 분류한 결과다.

| 공리 의존성 | 전체 | v0.5 |
|---|---:|---:|
| 공리 의존 없음 | 89 | 37 |
| `propext` | 52 | 10 |
| `propext`, `Quot.sound` | 13 | 12 |
| `propext`, `Classical.choice`, `Quot.sound` | 70 | 37 |
| `sorryAx` | 0 | 0 |
| 그 밖의 공리 조합 | 0 | 0 |
| **합계** | **224** | **96** |

### 판정

- 🟢 사용자 정의 비검증 공리 의존성 0건.
- 🟢 `sorryAx` 의존성 0건.
- 🟢 Lean 표준 논리 기반 안에서 검증 성공.
- 🟡 v0.5의 96개 정리 중 37개가 `Classical.choice`에 의존한다.
- 🔴 전체 이론을 무공리적·구성적 증명으로 묘사하면 허위다.

특히 `v5BooleanModel`은 `noncomputable def`로 선언된다. 구체적인 모형을 제시했다는 의미의 구성과 구성주의적 계산 가능성은 구별해야 한다.

---

## 0.5 CI의 감사 강도

### 🟡 Caveat

현재 CI는 다음 절차를 실행한다.

```bash
lake build
lake env lean AuditAxioms.lean | tee axioms_output.txt
```

그 후 `sorryAx` 문자열이 발견되면 실패한다.

해당 실행의 성공은 확인되었다. 그러나 CI 자체에는 다음 검사가 없다.

- 신규 공개 정리의 자동 발견
- 감사 목록과 원본 선언의 자동 집합 비교
- 예상 정리 개수 검증
- 사용자 추가 공리의 허용 목록 검사
- 비공개 정리 전수 직접 감사

즉, 미래에 `axiom`을 추가하거나 감사 목록에 정리를 등록하지 않더라도 현재 워크플로만으로는 모든 경우를 검출할 수 없다.

**이번 커밋에서는 수동 전수 대조 결과 해당 결함이 실제 누락으로 이어지지 않았다.**

---

# 1. 핵심 구조의 수학적 환원

## 1.1 v0.5에서 실제로 정의되는 구조

59–134행의 `CantorBooleanTotalSystem`을 수학적으로 정리한다.

내부 영역을

\[
I=\{a\mid \operatorname{InX}(a)\}
\]

라고 두고,

\[
a\le b\iff\operatorname{PartOf}(a,b)
\]

라고 정의한다.

또한

\[
T=L\vee\operatorname{rem}(L)
\]

로 둔다.

이때 다음 사실들이 강제된다.

1. \(I\)는 최소원소를 가진 격자다.
2. \(T\)는 \(I\)의 최대원소다.
3. 모든 내부 원소는 \(T\) 이하에 있다.
4. 내부의 엄격한 부분관계는 `Expr`와 정확히 대응한다.
5. \(I\)에는 모든 무한 이진 수열이 단사 매장된다.
6. \(L\) 아래의 원소는 가산이다.
7. `val`은 단조적이며 축소적이다.
8. `remove`는 일정한 격자적 차집합 조건을 만족한다.
9. `Comp`의 외부 경계가 \(T\)를 유일하게 선택한다.

이 중 4번과 9번이 현상성 식별 주장에 결정적이다.

## 1.2 `Expr`와 `Abs`의 완전한 순서 관계 환원

### 🔴 Kill-Shot — 추상화의 독립적 의미론 부재

99–102행을 검사하면 내부 객체 \(a,b\)에 대해 다음이 성립한다.

\[
\operatorname{Expr}(a,b)
\iff b<a.
\]

**증명.**

정방향은 `expr_implies_partOf`와 `expr_irrefl`에서 성립한다.

역방향은 `proper_part_abstracted`에서 즉시 성립한다.

따라서

\[
\boxed{
\operatorname{Abs}(a,b)
\iff
\operatorname{Expr}(a,b)
\iff
b<a
}
\]

이다.

이는 v0.5의 모든 모형에서 성립한다.

순서의 반대칭성 때문에 엄격한 부분관계의 역방향 표현은 자동으로 불가능하다.

따라서 `Abs`는 다음 내용을 독립적으로 표현하지 않는다.

- 정보 처리
- 표상 생성
- 의미론적 추상화
- 인식
- 관찰
- 자기모델링
- 인과적 구현

정확한 형식적 의미는 엄격한 부분순서의 역관계다.

그 결과 다음 정리들의 수학적 내용도 명확해진다.

| 정리 | 순서론적 내용 |
|---|---|
| `abs_asymm_v5` | 엄격순서의 비대칭성 |
| `abs_trans_derived` | 엄격순서의 추이성 |
| `no_cycle2_v5` | 길이 2 순환 불가능 |
| `no_cycle3_v5` | 길이 3 순환 불가능 |
| `no_abs_cycle_v5` | 유한 비공집합 경로 순환 불가능 |
| `unique_real_inX_v5` | 최대원소의 유일성 |

형식적 증명은 유효하다.

그러나 이 정리들에서 추상화나 인식의 추가적인 현상적 성질은 나오지 않는다.

---

# 2. Task D — Star-Root Fiat 제거 심사

## 2.1 원시 `X` 필드 삭제

### 🟢 Pass

v0.4에는 다음 필드가 있었다.

```lean
X : Obj
```

v0.5의 `CantorBooleanTotalSystem`에는 해당 필드가 없다.

141–142행에서 다음과 같이 정의된다.

```lean
def CantorBooleanTotalSystem.derivedX
    (s : CantorBooleanTotalSystem) : s.Obj :=
  s.join s.L (s.rem s.L)
```

따라서 `X`가 직접 지정된 원시 객체라는 v0.4의 형태는 제거되었다.

## 2.2 `join_rem_eq_derivedX`

### 🟢 Pass — 대표원 선택 독립성

392–397행의 정리는 모든 내부 \(a\)에 대해

\[
a\vee\operatorname{rem}(a)=T
\]

를 증명한다.

증명은 양방향 포함과 반대칭성으로 완결된다.

따라서 고정된 구조에서 처음에 어느 내부 원소를 선택해도 동일한 최대원소를 얻는다.

다만 `L`을 변경하면 전체 구조의 다른 필드와 공리까지 유지된다는 정리는 아니다.

## 2.3 `join_rem_covers`의 실제 강도

### 🔴 Kill-Shot — Top-Element Fiat

85–86행의 핵심 공리는 다음과 같다.

\[
\forall a,c\in I,\quad
c\le a\vee\operatorname{rem}(a).
\]

특히 \(a=\bot\)을 대입하면

\[
\forall c\in I,\quad
c\le\bot\vee\operatorname{rem}(\bot)
=\operatorname{rem}(\bot).
\]

그러므로

\[
\boxed{T=\operatorname{rem}(\bot)}
\]

이다.

사실 `L`조차 최대원소를 얻는 데 필요하지 않다.

더 강하게, 나머지 `rem` 관련 조건을 고려하면 임의의 최대원소를 가진 격자에서

\[
\operatorname{rem}(a):=T
\]

라는 상수 함수를 사용하여 `rem_inX`와 `join_rem_covers`를 만족시킬 수 있다.

따라서 이 공리 묶음은 최대원소의 존재를 직접 강제한다.

`rem`에 대해 다음 조건은 요구되지 않는다.

\[
a\wedge\operatorname{rem}(a)=\bot,
\]

\[
\operatorname{rem}(\operatorname{rem}(a))=a.
\]

따라서 `rem` 자체를 일반적인 격자의 여원 연산이라고 부르는 것도 과도하다.

`remove T a`를 이용하면 별도의 여원 존재를 얻을 수 있지만, 그것이 `rem a`와 일치한다는 보장은 없다.

또한 일반적 분배법칙도 명시적으로 요구되지 않는다.

**`CantorBooleanTotalSystem`이라는 이름만으로 모든 모형이 부울 대수라는 결론을 내릴 수 없다.**

## 2.4 `total_abstracts_parts_derived`

### 🟢 형식 / 🔴 독립적 기원 발견

401–403행의 증명은 다음 두 전제의 결합이다.

\[
a\le T
\]

와

\[
a<b\Rightarrow\operatorname{Abs}(b,a).
\]

따라서

\[
a\neq T\Rightarrow\operatorname{Abs}(T,a).
\]

v0.4의 `total_abstracts_parts`라는 전용 필드는 사라졌다.

그러나 최대원소의 존재와 모든 엄격한 부분관계에 대한 추상화 공리를 결합하면 동일한 별 모양 중심성이 강제된다.

## 2.5 `exists_unique_origin_derived`

### 🟢 Pass — 유일성 정리 자체

485–488행은 다음을 증명한다.

\[
\exists!x\in I,\quad
\neg\exists u\,\operatorname{Abs}(u,x).
\]

앞선 순서 환원을 적용하면

\[
\exists!x\in I,\quad
\neg\exists u\in I,\ x<u.
\]

최대원소가 존재하므로 유일한 극대원소는 최대원소다.

따라서

\[
\boxed{
\operatorname{IsRealInX}(a)\iff a=T
}
\]

이다.

형식적 오류는 없다.

다만 `Origin`이 독립적인 생성 원인, 시간적 선행자, 존재론적 근원이라는 의미는 증명되지 않는다.

## 2.6 `L_ne_derivedX_thm`

### 🟢 Pass

408–424행의 증명은 다음 열거를 구성한다.

\[
g(0)=L,\qquad g(n+1)=\operatorname{enumL}(n).
\]

칸토어 대각화로 이 열거에 포함되지 않는 내부 객체 \(w\)를 얻는다.

따라서

\[
w\neq L
\]

이고

\[
\neg\operatorname{Expr}(L,w).
\]

만약 \(L=T\)라면 모든 내부 진부분이 \(L\)에 의해 표현되어야 하므로 모순이다.

따라서

\[
\boxed{L\neq T}.
\]

이 증명은 `L ≠ X`를 직접 가정했던 v0.4와 구별된다.

다만 비가산 내부 영역과 가산 표현 범위를 이미 공리로 요구한다.

### Task D 최종 판정

| 요구사항 | 판정 |
|---|---|
| 원시 `X` 삭제 | 🟢 |
| 대표원과 무관한 최대원소 | 🟢 |
| `L ≠ X` 유도 | 🟢 |
| 유일한 내부 극대원소 증명 | 🟢 |
| 최대원소 사전 강제 제거 | 🔴 |
| 현상적 기원의 독립적 도출 | 🔴 |

**Star-Root Fiat의 직접적인 문법적 형태는 제거되었다. 최대원소의 사전 강제는 유지된다.**

---

# 3. Task B — 운영적 절제와 자동 확장 공격

## 3.1 원시 생존 관계 제거

### 🟢 Pass

v0.4의 원시 필드

```lean
SurvivesWithout : Obj → Obj → Prop
```

는 삭제되었다.

대신 88–92행에서

\[
r=\operatorname{remove}(a,u)
\]

에 다음 조건을 부과한다.

\[
r\in I,
\]

\[
r\le a,
\]

\[
r\wedge u=\bot,
\]

\[
a\le r\vee u.
\]

178–183행의 두 생존 조건은 다음과 같다.

\[
\operatorname{Partial}(a,u)
\iff a,u\in I\land r\neq\bot,
\]

\[
\operatorname{Intact}(a,u)
\iff a,u\in I\land a\neq\bot\land r=a.
\]

부분 생존과 완전 보존의 분리는 수학적으로 명확하다.

## 3.2 세 자명 공식에 대한 반박

### 🟢 Pass — `SurvivesIntact`에 한정

649–675행에서 반박하는 공식은 다음 세 가지다.

\[
W_1(a,u)=\neg\operatorname{Expr}(u,a),
\]

\[
W_2(a,u)=
a\neq u\land\neg\operatorname{Expr}(u,a),
\]

\[
W_3(a,u)=
a\neq u\land\neg\operatorname{Abs}(u,a).
\]

`overlap_witness`는 서로 비교 불가능하면서 겹치는 두 내부 객체를 강제한다.

\[
a\nleq u,\qquad u\nleq a,\qquad
a\wedge u\neq\bot.
\]

이 경우 세 공식은 모두 참이다.

그러나

\[
\operatorname{remove}(a,u)=a
\]

라고 가정하면

\[
a\wedge u=\bot
\]

가 되어 모순이다.

따라서 세 공식 모두 `SurvivesIntact`의 일반적인 정의가 될 수 없다.

증명은 유효하다.

---

## 3.3 신규 킬샷 — `SurvivesPartial`에서 v0.4 자동 확장 공식의 완전 부활

### 🔴 Kill-Shot

세 공식의 반박은 `SurvivesIntact`에만 적용된다.

600–610행에서 v0.4의 비대칭 제거 의존성에 대응하는 정리는 `SurvivesPartial`을 사용한다.

이 차이는 결정적이다.

### 정리

모든 v0.5 모형에서 내부 객체 \(a,u\)에 대해

\[
\boxed{
\operatorname{SurvivesPartial}(a,u)
\iff a\nleq u
}
\]

가 성립한다.

### 증명

먼저 \(a\le u\)라고 하자.

`remove_le`에 의해

\[
r\le a\le u.
\]

그러므로

\[
r=r\wedge u=\bot.
\]

이는 저장소의 `partOf_implies_remove_eq_bot`에서 이미 증명된다.

반대로 \(r=\bot\)이라 하자.

`remove_covers`에서

\[
a\le r\vee u=\bot\vee u=u.
\]

따라서

\[
r=\bot\iff a\le u.
\]

부정하면

\[
r\neq\bot\iff a\nleq u.
\]

증명 종료.

앞서 증명한 `Expr` 환원을 적용하면

\[
a\le u
\iff
a=u\lor\operatorname{Expr}(u,a).
\]

따라서

\[
\boxed{
\operatorname{SurvivesPartial}(a,u)
\iff
a\neq u\land\neg\operatorname{Expr}(u,a)
}
\]

이고 동시에

\[
\boxed{
\operatorname{SurvivesPartial}(a,u)
\iff
a\neq u\land\neg\operatorname{Abs}(u,a)
}
\]

이다.

두 동치는 내부 영역에서 성립한다. 전체 `Obj`로 확장하려면 양쪽에 `InX a ∧ InX u` 조건을 포함하면 된다.

이것은 특정 반례 모형의 우연한 성질이 아니다.

**모든 v0.5 모형에서 강제되는 일반 정리다.**

### 결과

| 공식 | `SurvivesPartial` | `SurvivesIntact` |
|---|---|---|
| `¬ Expr u a` | 자기 자신에서 실패 | 실패 |
| `a ≠ u ∧ ¬ Expr u a` | **내부에서 정확히 동치** | 실패 |
| `a ≠ u ∧ ¬ Abs u a` | **내부에서 정확히 동치** | 실패 |

v0.4 감사 보고서가 제시했던 수정된 자동 절제 공격은 부분 생존에 대해 그대로 살아남는다.

더욱이 `abs_implies_removal_dep_partial`이 사용하는 생존 개념이 바로 이것이다.

따라서 비대칭 제거 의존성 자체는 여전히 순서 관계에서 복원된다.

---

## 3.4 `no_linear_order_admits_remove`

### 🟢 Pass

682–716행은 전체 v0.5 구조 없이도 적용 가능한 독립적인 순서론 정리다.

다음 세 원소가 있다고 하자.

\[
\bot<L<T.
\]

그리고

\[
r=\operatorname{remove}(T,L).
\]

선형성이 있으므로 \(r\le L\) 또는 \(L\le r\)이다.

첫 번째 경우

\[
r=r\wedge L=\bot.
\]

두 번째 경우

\[
L=r\wedge L=\bot.
\]

두 번째 경우는 즉시 모순이다.

첫 번째 경우 `remove_covers`에 의해

\[
T\le r\vee L=L.
\]

이 역시 \(L<T\)와 모순이다.

따라서 해당 조건을 만족하는 제거 연산은 존재하지 않는다.

주목할 점은 이 증명이 `remove_le`조차 필요로 하지 않는다는 사실이다.

### 적용 범위

| 구조 | 판정 |
|---|---|
| \(\omega+2\) | 배제 |
| 세 원소 이상의 유계 선형순서 | 배제 |
| 비가산 유계 선형순서에서 내부 중간원소 존재 | 배제 |
| 두 원소 부울 대수 자체 | 이 보조정리만으로 배제되지 않음 |
| 모든 v0.5 선형 내부 영역 | 배제 |

`모든 선형순서가 remove를 가질 수 없다`는 무조건적인 문장은 거짓이다.

두 원소 부울 대수는 차집합을 가진다.

정확한 정리에는 \(\bot<L<T\)가 필요하다.

## 3.5 `no_linear_order_admits_ablation`

### 🟢 Pass / 🟡 과잉결정

720–731행은 일반 보조정리를 v0.5 전체 구조에 적용한다.

`L_ne_derivedX_thm`을 사용하므로 이 적용 증명에는 칸토어 논증이 간접적으로 들어간다.

한편 전체 v0.5에서는 이미 `overlap_witness`가 비교 불가능한 두 내부 객체를 강제한다.

그러므로 `remove`를 사용하지 않고도 선형성은 배제된다.

이 문제를 피하는 증거가 독립적인 `no_linear_order_admits_remove`이다.

---

## 3.6 신규 검증 — 나머지 v0.5 조건을 만족하지만 `remove`를 부착할 수 없는 구조

### 🟢 Pass — 절제 연산의 실질적인 구조 제한

v0.4 Section 8.3의 요구를 더 엄격하게 해석하여 `remove` 관련 필드만 삭제한 구조를 고려한다.

다음 곱격자를 구성한다.

\[
I=
\operatorname{FinCofin}(\mathbb N)
\times\mathcal P(\mathbb N)
\times C_3,
\]

여기서

\[
C_3=\{0<c<1\}.
\]

최대원소와 논리 객체를

\[
T=(\mathbb N,\mathbb N,1),
\]

\[
L=(\mathbb N,\varnothing,0)
\]

로 둔다.

- `Expr`는 엄격한 역포함 관계로 둔다.
- `rem`은 상수 \(T\)로 둔다.
- `val`은 첫째·셋째 좌표를 보존하고 둘째 좌표에 저장소의 `v5ValSet` 연산을 적용한다.
- `Handle`은 항상 거짓으로 둔다.
- \(T\)의 `Comp`는 외부 객체로 둔다.
- 다른 내부 \(a\)의 `Comp`는 \(a\) 자신으로 둔다.
- 산술과 수열 매장은 기존 모형과 동일한 방식으로 구성한다.
- 비교 불가능하면서 중첩되는 원소는 둘째 좌표에서 선택한다.

그러면 나머지 구조 조건을 만족시킬 수 있다.

하지만 다음 원소들을 고려하자.

\[
a=(\varnothing,\varnothing,1),
\qquad
u=(\varnothing,\varnothing,c).
\]

`remove_le`에 의해 제거 결과는

\[
r=(\varnothing,\varnothing,d)
\]

이어야 한다.

`remove_disjoint`에 의해

\[
\min(d,c)=0
\]

이므로 \(d=0\)이다.

그런데 `remove_covers`는

\[
1\le\max(0,c)=c
\]

를 요구한다.

모순이다.

따라서 `remove`는 나머지 조건을 만족하는 모든 구조에 자동 부착될 수 없다.

이 수기 반례는 v0.5의 절제 연산이 실제로 모형의 범위를 줄인다는 사실을 확인한다.

단, 물리적 개입 의미론까지 확보했다는 결론은 나오지 않는다.

---

## 3.7 부울 대수 위의 자동 확장

### 🔴 Kill-Shot — 독립적 개입 의미론

임의의 부울 대수에서

\[
r=a\wedge\neg u
\]

로 정의하자.

그러면

\[
r\le a,
\]

\[
r\wedge u=\bot,
\]

\[
a=(a\wedge u)\vee(a\wedge\neg u)
\le u\vee r.
\]

따라서 모든 제거 연산 공리가 성립한다.

더 강하게 부울 대수에서는 이러한 조건을 만족하는 \(r\)이 유일하다.

실제로

\[
r\le a\wedge\neg u
\]

이고

\[
a\wedge\neg u
\le(r\vee u)\wedge\neg u
=r.
\]

따라서

\[
\boxed{\operatorname{remove}(a,u)=a\wedge\neg u}.
\]

그 결과

\[
\operatorname{SurvivesIntact}(a,u)
\iff
a\neq\bot\land a\wedge u=\bot
\]

가 된다.

두 생존 판정 모두 정적 집합 관계로 환원된다.

다음 요소는 여전히 존재하지 않는다.

- 개입 전 시스템 상태
- 시간에 따른 상태 전이
- 제거 이후 재실행
- 관측 가능한 출력
- 기능 손실이나 보상 작용
- 개입 때문에 달라진 실제 인과 경로

### Task B 최종 판정

| 요구사항 | 판정 |
|---|---|
| 원시 생존 관계 삭제 | 🟢 |
| 절제 후 잔여 객체의 도입 | 🟢 |
| 완전 생존에 대한 세 공식 반박 | 🟢 |
| 선형순서의 제거 연산 불가능성 | 🟢 |
| 모든 구조에 대한 자동 부착 차단 | 🟢 |
| 부분 생존의 수정 공식 차단 | 🔴 |
| 부울 대수의 정적 자동 확장 차단 | 🔴 |
| 독립적인 물리 개입 의미론 | 🔴 |

---

# 4. Task A — 내부 산술과 괴델적 논리성

## 4.1 `num`, `addOp`, `mulOp`

### 🟢 Pass — 산술 부분구조

120–128행은 다음을 요구한다.

\[
\operatorname{num}:\mathbb N\hookrightarrow I
\]

및

\[
\operatorname{num}(n)<L.
\]

그리고

\[
\operatorname{addOp}
(\operatorname{num}(m),\operatorname{num}(n))
=
\operatorname{num}(m+n),
\]

\[
\operatorname{mulOp}
(\operatorname{num}(m),\operatorname{num}(n))
=
\operatorname{num}(mn).
\]

따라서

\[
N^*=\operatorname{im}(\operatorname{num})
\]

에 제한하면

\[
(N^*,\operatorname{addOp},\operatorname{mulOp})
\cong
(\mathbb N,+,\times)
\]

가 성립한다.

영원소와 후속자 역시 다음과 같이 정의할 수 있다.

\[
0^*=\operatorname{num}(0),
\]

\[
S^*(x)=
\operatorname{addOp}(x,\operatorname{num}(1)).
\]

v0.4의 단순한 자연수 단사 매장보다 강한 수학적 조건이다.

`addOp_comm_on_num`, `mulOp_comm_on_num` 역시 유효하다.

## 4.2 신규 킬샷 — 모든 자연수 단사 매장에 대한 산술 사후 부착

### 🔴 Kill-Shot

995–1012행을 검사하면 `v5AddOp`와 `v5MulOp`는 다음 방식으로 정의된다.

입력이 자연수 코드 쌍인지 고전적으로 판정하고, 존재하면 `Classical.choose`로 원래 자연수를 회수한다.

그 후 Lean의 자연수 덧셈과 곱셈을 실행한 결과를 다시 코드화한다.

코드 쌍이 아니면 `bot`을 반환한다.

이 구성은 일반화된다.

임의의 단사 함수

\[
e:\mathbb N\hookrightarrow A
\]

와 기본값 \(d\in A\)가 주어졌다고 하자.

다음과 같이 정의할 수 있다.

\[
x\oplus y=
\begin{cases}
e(m+n)&x=e(m),\ y=e(n),\\
d&\text{그 밖의 경우}.
\end{cases}
\]

\[
x\otimes y=
\begin{cases}
e(mn)&x=e(m),\ y=e(n),\\
d&\text{그 밖의 경우}.
\end{cases}
\]

단사성 때문에 역상은 유일하다.

따라서 임의의 기존 자연수 코드 매장에 대해 두 연산을 추가할 수 있다.

\[
\boxed{
\text{자연수 단사 매장}
\Longrightarrow
\text{산술 연산을 보존하는 확장의 존재}
}
\]

이 결과는 `add_hom`, `mul_hom`이 거짓이라는 뜻이 아니다.

**기존 순서·표현 구조에서 산술적 능력이 독립적으로 발생했다는 주장을 반박한다.**

## 4.3 `L`이 산술 연산을 표현하는가?

### 🟡 Caveat

저장소는 다음을 증명한다.

\[
\forall n,\quad
\operatorname{Abs}(L,\operatorname{num}(n)).
\]

그러나 이는 자연수 코드가 \(L\)의 진부분이라는 뜻이다.

다음 명제들은 증명되지 않았다.

- `L` 내부에 덧셈 공식이 존재한다.
- `L` 내부에 곱셈 공식이 존재한다.
- 연산 그래프가 내부 구문으로 표현된다.
- `val`이 산술식을 해석한다.
- `L`이 산술 증명을 수행한다.
- `L`이 자신의 증명 관계를 표현한다.

모형에 산술 부분대수가 존재하는 것과 특정 논리 객체가 그 산술을 계산하고 증명하는 것은 서로 다른 명제다.

## 4.4 괴델·타르스키 관련 판정

### 🔴 Kill-Shot

다음 형식적 요소는 존재하지 않는다.

| 요소 | 여부 |
|---|---|
| 형식언어의 구문 자료형 | 없음 |
| 공식의 귀납적 정의 | 없음 |
| 증명 객체 | 없음 |
| 증명 검사 관계 | 없음 |
| `Provable` 술어 | 없음 |
| 구문적 치환 | 없음 |
| 대각 보조정리의 구문적 구현 | 없음 |
| 내부 진리 술어 | 없음 |
| 재귀적 공리화 | 없음 |
| 산술적 건전성·무모순성 가정 | 없음 |

`cantor_diagonal_unexpressible_in_L`은 집합론적 대각선 논증이다.

괴델 불완전성 정리나 타르스키 진리 비정의성 정리의 형식화로 해석할 근거는 없다.

### Task A 최종 판정

- 🟢 산술 연산을 갖춘 자연수 부분구조.
- 🟢 산술 코드에 대한 연산 보존.
- 🟡 고전적 사후 확장.
- 🔴 기존 구조에서의 산술 연산 독립적 도출.
- 🔴 실제 내부 증명가능성 및 괴델적 자기지시.

---

# 5. Task C — 비퇴화 평가와 자기반사

## 5.1 `const_val_fails_v5`

### 🟢 Pass / 🟡 전제 의존

523–527행은 상수 평가 함수가 불가능함을 증명한다.

그러나 이미 다음 조건이 주어진다.

\[
\operatorname{val}(T)=T
\]

및

\[
\exists a\in I,\quad
\operatorname{val}(a)\neq T.
\]

상수라면 첫 번째 조건에 의해 그 상수는 \(T\)여야 하므로 두 번째 조건과 모순이다.

증명은 유효하다.

더욱이 `val_contractive`와 최소원소 조건으로

\[
\operatorname{val}(\bot)=\bot
\]

가 성립한다.

\(\bot\neq T\)이므로 `val_nonconstant`는 실제로 다른 공리에서 유도 가능한 중복 조건이다.

## 5.2 `id_val_fails_v5`

### 🟢 Pass / 🟡 직접적인 공리 재진술

529–532행의 증명은 다음 공리를 직접 사용한다.

\[
\exists a\in I,\quad
\operatorname{val}(a)\neq a.
\]

그러므로 내부 전체에서 항등함수일 수 없다.

이 정리는 비항등성을 독립적으로 발견한 것이 아니다.

비항등성의 존재 증인과 전칭적 항등성 사이의 직접적인 모순이다.

## 5.3 `v5Val`의 실제 연산

906–909행에서

\[
\operatorname{val}(E,O)
=
(E,D(O))
\]

이고

\[
D(O)=\{n\mid n\in O\land n+1\in O\}.
\]

이는 인접한 다음 원소가 존재하는 위치만 남기는 집합 축소 연산이다.

다음 성질이 성립한다.

\[
D(O)\subseteq O,
\]

\[
O\subseteq P\Rightarrow D(O)\subseteq D(P).
\]

그러나 일반적으로 멱등적이지 않다.

예를 들어

\[
O=\{0,1,2\}
\]

이면

\[
D(O)=\{0,1\},
\]

\[
D^2(O)=\{0\}.
\]

따라서 일반적인 내부 연산자나 완결된 평가기로 간주할 수도 없다.

고정점은 다음 조건과 동치다.

\[
D(O)=O
\iff
\forall n,\ n\in O\Rightarrow n+1\in O.
\]

즉, 무한 꼬리 집합들과 공집합이 고정점이다.

## 5.4 신규 킬샷 — 최대원소 판별 함수

### 🔴 Kill-Shot

모든 v0.5 모형에서 기존 `val`을 다음 함수로 교체하는 것을 고려한다.

\[
v(a)=
\begin{cases}
T&a=T,\\
\bot&a\neq T.
\end{cases}
\]

외부 객체도 \(\bot\)으로 보내면 된다.

이 함수는 다음 조건을 모두 만족한다.

- 내부 폐쇄성
- 최대원소 고정
- 비상수성
- 비항등성
- 단조성
- 축소성

비항등성의 증인은 \(L\)이다.

\[
\bot<L<T
\]

이므로

\[
v(L)=\bot\neq L.
\]

단조성 역시 \(a=T\)이고 \(a\le b\)라면 \(b=T\)라는 사실에서 즉시 성립한다.

이 함수에는 자기표현, 판단, 해석, 계산 과정이 전혀 요구되지 않는다.

그런데 모든 `val` 관련 공리를 통과한다.

\[
\boxed{
\text{최대원소 여부를 검사하는 분기 하나로 모든 평가 공리 충족}
}
\]

### Task C 최종 판정

| 요구사항 | 판정 |
|---|---|
| 상수 함수 배제 | 🟢 |
| 항등 함수 배제 | 🟢 |
| 단조성과 축소성 | 🟢 |
| 단순 판별 함수 배제 | 🔴 |
| 자기표현 평가 | 🔴 |
| 평가 결과의 후속 처리 영향 | 🔴 |
| 독립적인 자기인식 의미론 | 🔴 |

---

# 6. 칸토어 대각화와 비가산성

## 6.1 `cantor_no_surj_nat_to_inX`

### 🟢 Pass

202–218행은 임의의 함수

\[
g:\mathbb N\to Obj
\]

에 대해

\[
\exists w\in I,\quad
\forall n,\ g(n)\neq w
\]

를 증명한다.

매장 함수

\[
e:2^{\mathbb N}\hookrightarrow I
\]

가 주어진다.

각 \(g(n)\)이 매장의 상에 속하면 역상을 고전적으로 선택하여 \(n\)번째 비트를 뒤집는다.

만약 구성된 대각 수열 \(d\)에 대해

\[
g(k)=e(d)
\]

라면 단사성 때문에 선택한 수열은 \(d\)이며

\[
d(k)=\neg d(k)
\]

가 된다.

모순이다.

증명은 정확하다.

## 6.2 `no_countable_model_of_v5`

### 🟢 Pass

235–248행은

\[
g:Obj\to\mathbb N
\]

가 단사일 수 없음을 증명한다.

단사 함수가 존재하면 그 상에서 역함수를 선택하고 상 밖에서는 `bot`을 반환하여 자연수로부터 전체 객체를 덮는 함수를 만들 수 있다.

이는 앞선 대각화와 모순이다.

따라서

\[
\boxed{|Obj|\ge 2^{\aleph_0}}
\]

이며, 이미 내부 영역 자체에 대해서도

\[
\boxed{|I|\ge 2^{\aleph_0}}
\]

이다.

단순히 무한하다는 주장보다 강하다.

## 6.3 구체적 배제 대상

| 후보 | 배제 여부 | 증거 수준 |
|---|---|---|
| `Fin n` | 🟢 | 직접 Lean 정리 |
| `Bool × Bool` | 🟢 | 직접 Lean 정리 |
| `Fin k → Bool` | 🟢 | 직접 Lean 정리 |
| `Nat` | 🟢 | 직접 Lean 정리 |
| `Option Nat` | 🟢 | 직접 Lean 정리 |
| `List Bool` | 🟢 | 직접 Lean 정리 |
| 임의의 가산 집합 | 🟢 | 일반 Lean 정리 |
| 유한 문자열 전체 | 🟢 | 가산성으로부터 귀결 |
| 표준 튜링 머신의 유한 지지 구성 공간 | 🟢 | 가산성으로부터 귀결 |
| PA의 유한 구문 객체 | 🟢 | 가산성으로부터 귀결 |
| 유한 프로그램 집합 | 🟢 | 가산성으로부터 귀결 |
| 계산 가능한 무한 이진 수열 전체 | 🟢 | 가산성으로부터 귀결 |
| 임의의 무한 테이프 내용 전체 | 배제되지 않음 | 비가산 가능 |
| 무한 이진 수열 전체 | 배제되지 않음 | 비가산 |
| 연속적 상태공간 | 일괄 배제 불가 | 추가 구조 필요 |

튜링 머신과 PA 구문에 대한 개별 Lean 부호화 정리가 저장소에 존재하는 것은 아니다. 일반 가산성 정리를 해당 대상에 적용한 수학적 귀결이다.

## 6.4 계산 가능 물리 기질에 관한 과잉 해석

### 🟡 Caveat

다음 명제는 성립한다.

\[
\text{전체 객체 영역이 가산인 v0.5 모형은 존재하지 않는다.}
\]

그러나 다음 명제는 증명되지 않는다.

\[
\text{계산 가능한 물리 법칙을 가진 모든 모형은 배제된다.}
\]

계산 가능한 법칙이 비가산 상태공간 위에서 작동할 수 있기 때문이다.

예를 들어 무한 이진 수열 공간 위의 이동 연산

\[
\sigma(f)(n)=f(n+1)
\]

은 유한한 규칙으로 정의되지만 그 정의역은 비가산이다.

또한 유한한 기질의 가능한 역사, 무한 입력, 확률분포, 부분집합 등을 객체 영역으로 선택하면 기질 자체와 객체 영역의 기수가 달라질 수 있다.

기수 배제 정리는 무엇을 `Obj`로 삼았는지에 의존한다.

---

## 6.5 `cantor_diagonal_unexpressible_in_L`

### 🟢 형식 / 🟡 정리문의 약함

222–229행은 다음을 증명한다.

\[
\exists w\in I,\quad
\neg\operatorname{Expr}(L,w).
\]

그러나 이 정리의 결론 자체는 `expr_irrefl`만으로 이미 성립한다.

바로

\[
w=L
\]

을 선택하면 된다.

\[
L\in I,\qquad
\neg\operatorname{Expr}(L,L).
\]

따라서 해당 정리문은 대각화의 실질적인 강도를 완전히 표현하지 않는다.

다만 실제 증명에서는 `enumL`의 상 밖에 있는 대각 객체를 구성한다.

또한 `L_ne_derivedX_thm`에서는 \(L\) 자체를 열거에 추가하여 이 자명성을 피한다.

정리문을 강화하려면 적어도

\[
\exists w\in I,\quad
w\neq L\land
\neg\operatorname{Expr}(L,w)
\]

를 요구해야 한다.

더 강한 수학적 사실은 모든 가산 목록을 벗어나는 내부 객체가 존재한다는 `cantor_no_surj_nat_to_inX`에 이미 들어 있다.

## 6.6 비가산성의 도출인가, 사전 부과인가?

### 🟡 Caveat — Cardinality Fiat

130–132행은 다음을 공리로 받는다.

\[
2^{\mathbb N}\hookrightarrow I.
\]

따라서 비가산성의 핵심 전제가 이미 구조에 포함되어 있다.

비가산성은 `Abs`, `val`, `remove`, 산술 부분구조 또는 자기평가에서 발생하지 않는다.

임의의 가산 모형에 대해 비가산 매장을 추가할 수 없다는 사실이 원천적으로 강제된다.

수학적 배제 정리는 유효하다.

다만 왜 현상적 의식이 반드시 연속체 기수 이상의 객체 영역을 가져야 하는지는 전혀 증명되지 않았다.

---

# 7. 비가산 비현상적 반례

## 7.1 반례 A — 저장소 자체의 `v5BooleanModel`

### 🔴 Kill-Shot

829–1047행 및 후속 구조 생성 코드를 검사하면 내부 영역의 수학적 형태는 다음과 같다.

\[
I=
\operatorname{FinCofin}(\mathbb N)
\times\mathcal P(\mathbb N).
\]

첫째 좌표는 자연수의 유한 또는 여유한 부분집합이다.

둘째 좌표는 임의의 자연수 부분집합이다.

외부 객체는 `Option`의 `none`이다.

| 구성 요소 | 실제 수학적 내용 |
|---|---|
| `PartOf` | 좌표별 포함관계 |
| `join` | 합집합 |
| `meet` | 교집합 |
| `rem` | 좌표별 여집합 |
| `remove` | 차집합 |
| `Expr` | 엄격한 역포함 |
| `Handle` | 내부 부분관계 |
| `val` | 둘째 좌표의 인접 원소 필터 |
| `num n` | 첫째 좌표의 단원소 집합 |
| `addOp`, `mulOp` | 자연수 역코딩 후 연산 |
| `derivedX` | 전체집합 쌍 |
| `L` | 첫째 전체집합과 둘째 공집합 |

이 모형에는 실제 시간, 실행 장치, 감각기관, 관찰 과정, 물리적 인과율, 주관적 경험에 대한 독립적인 해석이 없다.

순수한 정적 집합 구조만으로 모든 v0.5 공리를 만족한다.

엄밀히 말해 이 집합 구조에 현상성이 절대로 없다는 명제 역시 형식 체계에서 증명할 수 없다.

결정적인 사실은 **현상성 해석을 제공하지 않고도 전체 공리와 모든 구조적 결론이 성립한다는 것**이다.

---

## 7.2 반례 B — 더 큰 비가산 집합 대수

### 🔴 Kill-Shot

임의의 무한 집합 \(S\)가 자연수의 사본을 포함한다고 하자.

다음 구조를 고려한다.

\[
I_S=
\operatorname{FinCofin}(\mathbb N)
\times\mathcal P(S).
\]

\[
T=(\mathbb N,S),
\]

\[
L=(\mathbb N,\varnothing).
\]

나머지 격자 연산은 좌표별로 정의한다.

`remove`는 차집합으로 정의한다.

`val`은 앞서 구성한 최대원소 판별 함수로 둔다.

`Handle`은 항상 거짓으로 둔다.

`Comp T`만 외부로 보내고 다른 내부 객체의 `Comp`는 자기 자신으로 둔다.

산술은 첫째 좌표 단원소 집합에 부착한다.

자연수에서 \(S\)로의 단사를 이용하여 둘째 좌표에 모든 이진 수열을 매장한다.

그러면 v0.5 조건을 만족한다.

특히

\[
S=\mathbb R
\]

로 두면

\[
\boxed{
\operatorname{FinCofin}(\mathbb N)
\times\mathcal P(\mathbb R)
}
\]

이라는 더 큰 비가산 정적 집합 모형을 얻는다.

이 구성은 특정한 저장소 모형에만 의존하지 않는다.

### 결론

비가산성 제한을 강화하더라도 정적 집합론적 모형의 광범위한 계열이 살아남는다.

---

## 7.3 반례 후보의 정정 — 순수한 \(\mathcal P(\mathbb R)\)

### 🔴 해당 반례는 통상적 포함순서로는 실패

실수 멱집합 전체를 통상적인 포함관계로 둔 모형이 자동으로 v0.5를 만족한다는 주장은 틀린다.

임의의 \(L\subseteq\mathbb R\)에 대해

\[
\downarrow L=\mathcal P(L).
\]

자연수 코드가 서로 다른 진부분으로 무한히 존재해야 하므로 \(L\)은 유한할 수 없다.

그러나 \(L\)이 무한이면 고전적 집합론에서

\[
|\mathcal P(L)|\ge 2^{\aleph_0}.
\]

반면 v0.5는

\[
\{a\mid a<L\}
\]

가 가산이어야 한다.

모순이다.

따라서 자연스러운 포함관계를 가진 순수 멱집합 대수는 배제된다.

동일한 이유로 순수한

\[
\mathcal P(\mathbb N)
\]

도 실패한다.

### 추가 귀결

고전적 집합론에서 무한 완비 부울 대수의 무한 주아이디얼은 비가산이다. 따라서 가산 무한인 \(L\)의 주아이디얼을 요구하는 현재 조건은 완비 부울 대수 전체를 사용하는 자연스러운 후보에도 강한 제한을 준다.

저장소가 첫째 좌표로 `FinCofin`을 사용한 이유와 일치한다.

---

## 7.4 무한 퇴행

### 🔴 Kill-Shot — 유한 순환 배제와 무한 사슬 배제의 혼동

`v5BooleanModel`에서

\[
A_n=(\varnothing,\{k\mid k\ge n\})
\]

으로 둔다.

그러면

\[
A_{n+1}<A_n
\]

이므로

\[
\operatorname{Abs}(A_n,A_{n+1})
\]

이다.

따라서

\[
A_0\to A_1\to A_2\to\cdots
\]

라는 무한 추상화 경로가 존재한다.

역방향으로 증가하는 무한 진부분 사슬 역시 구성할 수 있다.

`no_abs_cycle_v5`는 유한 순환을 배제하지만 정초성이나 무한 퇴행의 부재를 증명하지 않는다.

---

# 8. `IsQ`와 `IsTotalQ`

## 8.1 `derivedX_isQ`

### 🟢 형식 / 🟡 사전 보장

166–171행의 정의는 다음과 같다.

\[
\operatorname{IsQ}(a)
\iff
\operatorname{val}(a)=a
\land
\neg\operatorname{Handle}(a,\operatorname{Comp}(a))
\land
\operatorname{Abs}(a,L).
\]

최대원소에 대해

- `val_X`는 첫째 조건을 직접 강제한다.
- `X_not_handle_comp_X`는 둘째 조건을 직접 강제한다.
- `derivedX_abstracts_L`은 셋째 조건을 유도한다.

503–504행의 증명이 정확히 이 구조다.

세 검사 중 두 개는 이미 특정 최대원소에 대해 직접 가정된다.

## 8.2 `isTotalQ_iff_derivedX`

### 🟢 형식 / 🔴 식별의 독립성

정의는 다음과 같다.

\[
\operatorname{IsTotalQ}(a)
\iff
\operatorname{IsQ}(a)
\land
\neg\operatorname{InX}(\operatorname{Comp}(a)).
\]

512–520행은

\[
\operatorname{IsTotalQ}(a)\iff a=T
\]

를 증명한다.

이 증명의 정방향에서 필요한 `IsQ`의 정보는 `Abs a L`이 제공하는 내부 소속성뿐이다.

따라서 다음의 더 직접적인 결과가 성립한다.

\[
\boxed{
a\in I
\Rightarrow
\big(
\neg\operatorname{InX}(\operatorname{Comp}(a))
\iff a=T
\big)
}
\]

이는 `comp_X_exterior`와 `proper_part_comp_inX`만으로 성립한다.

결국 내부 영역에서 다음이 모두 동치다.

\[
\boxed{
\begin{aligned}
a=T
&\iff\operatorname{IsRealInX}(a)\\
&\iff\operatorname{IsCompleteInX}(a)\\
&\iff\operatorname{IsTotalQ}(a)\\
&\iff\neg\operatorname{InX}(\operatorname{Comp}(a)).
\end{aligned}
}
\]

`IsTotalQ`의 유일성은 독립적인 현상성 검사들이 하나의 객체로 수렴한 결과라고 해석할 수 없다.

이미 외부 경계 조건이 최대원소를 단독으로 선택한다.

## 8.3 신규 킬샷 — `Comp`는 여원일 필요조차 없다

다음 정의를 고려하자.

\[
\operatorname{Comp}(a)=
\begin{cases}
e&a=T,\\
a&a\in I,\ a\neq T.
\end{cases}
\]

여기서 \(e\notin I\)이다.

`Handle`을 항상 거짓으로 둔다.

그러면

- `comp_X_exterior`
- `proper_part_comp_inX`
- `X_not_handle_comp_X`
- `L_not_handle_comp_L`
- `expr_not_comp`

가 모두 성립한다.

마지막 조건은 `Expr`의 비반사성과 외부 객체에 대한 표현 불가능성에서 나온다.

따라서 `Comp`는 실제 여집합이나 환경을 나타낼 필요가 없다.

최대원소에만 외부 표식을 붙이는 함수로 충분하다.

이것은 `IsTotalQ`의 유일성이 얼마나 직접적으로 설계되어 있는지를 보여준다.

## 8.4 `intermediate_part_can_be_local_isQ`

### 🟢 Pass — 반례가 정확히 기록되어 있음

1364–1368행은 다음 네 명제를 동시에 증명한다.

\[
\operatorname{IsQ}(B),
\]

\[
\neg\operatorname{IsTotalQ}(B),
\]

\[
\operatorname{FalsifierS}(B),
\]

\[
\neg\operatorname{IsRealInX}(B).
\]

여기서

\[
B=(\mathbb N,\{n\mid n\ge1\}).
\]

따라서

\[
L<B<T.
\]

둘째 좌표는 후속자에 대해 닫혀 있으므로 `val`의 고정점이다.

동시에 \(B\)의 여집합은 \(B\)의 부분집합이 아니므로 해당 `Handle` 조건도 충족된다.

### 더 강한 결과

모든 양의 자연수 \(k\)에 대해

\[
B_k=(\mathbb N,\{n\mid n\ge k\})
\]

로 두면 동일한 논증이 성립한다.

따라서 저장소 모형에는 가산 무한히 많은 서로 다른 국소 `IsQ` 진부분이 존재한다.

결론은 다음과 같다.

\[
\boxed{
\operatorname{IsQ}(a)
\not\Rightarrow
\operatorname{IsRealInX}(a)
}
\]

국소 `IsQ`를 유일한 현상적 전체와 동일시하는 주장은 자체 모형에서 반박된다.

---

# 9. Goal 2 — Theorem A

## 구조적 동형 장벽

### 🟢 Pass

1428–1449행의 `SystemIsoV5`는 다음 구조를 보존한다.

- 객체의 전단사 대응
- `InX`
- `PartOf`
- `join`, `meet`
- `rem`, `remove`
- `Expr`, `Handle`
- `val`, `Comp`
- `L`, `bot`
- `num`, `addOp`, `mulOp`
- `embedSeq`, `enumL`

따라서 단순한 관계 그래프 동형보다 강한 동형이다.

`derivedX`의 보존은 원시 필드로 요구하지 않고 다음 계산에서 유도된다.

\[
\begin{aligned}
f(T_1)
&=f(L_1\vee\operatorname{rem}_1(L_1))\\
&=L_2\vee\operatorname{rem}_2(L_2)\\
&=T_2.
\end{aligned}
\]

## 9.1 두 후보 모형의 실제 차이

1693–1709행에서

```lean
structure PhenomV5Obj where
  raw : V5Obj

structure PhysV5Obj where
  raw : V5Obj
```

로 정의한다.

두 모형은 동일한 `v5BooleanModel`을 서로 다른 포장 자료형으로 운반한 것이다.

따라서

\[
M_Q\cong M_P
\]

는 의도적으로 구성된 사실이다.

두 포장 자료형의 이름 외에 독립적으로 확보된 현상적·물리적 차이는 없다.

## 9.2 `v5_non_iso_separation_necessary`

1753–1760행의 정리는 임의의 동형 불변 술어 \(P\)에 대해

\[
P(M_Q,T_Q)\iff P(M_P,T_P)
\]

를 증명한다.

따라서

\[
P(M_Q,T_Q)\land
\neg P(M_P,T_P)
\]

는 불가능하다.

### 판정

- 🟢 임의의 동형 불변 술어에 대한 조건부 불가능성 정리.
- 🟢 비가산성, 산술, 절제, 평가 조건을 추가해도 해당 동형 장벽 유지.
- 🔴 현실의 현상적 의식과 현실의 물리적 전체가 동형이라는 증명.
- 🔴 실제 물리주의 또는 이원론에 대한 일반적 결정.

이 정리는 구조적 식별의 필요조건을 밝힌다.

실제 두 후보의 독립적 차이를 발견하지 않는다.

---

# 10. Goal 2 — Theorem B

## 무표지 관계 자기동형과 대칭 깨짐

## 10.1 `PlainRelAutoV5`

### 🟢 Pass

1768–1774행에서 자기동형은 오직 다음 두 관계를 보존한다.

\[
\operatorname{InX},\qquad\operatorname{Expr}.
\]

다음 조건은 요구하지 않는다.

- `derivedX` 고정
- `L` 고정
- `val` 보존
- `PartOf` 보존
- `remove` 보존

그런데 `IsRealInX`는 두 관계에서 정의 가능하며 유일하게 실현된다.

따라서 모든 해당 자기동형 \(\sigma\)에 대해

\[
\sigma(T)=T
\]

가 성립한다.

직접적인 순환논증은 없다.

## 10.2 `v5_not_homogeneous_inX`

### 🟢 Pass

내부 영역이 자기동형 작용 아래 추이적이라고 가정하면

\[
\sigma(T)=L
\]

인 자기동형이 존재한다.

그러나 모든 자기동형은 \(T\)를 고정한다.

그러므로

\[
T=L
\]

이 되어 `L_ne_derivedX_thm`과 모순이다.

수학적으로 정확하다.

## 10.3 `Option Int` 개선의 실제 범위

### 🟢 `all_inX` 결함 제거

1822–1836행의 정의는 다음과 같다.

\[
I=\{\operatorname{some}(i)\mid i\in\mathbb Z\}.
\]

외부 객체는 `none`이다.

따라서 v0.4의 정수 전체 내부 소속성에서 발생했던 즉각적인 외부 객체 부재 모순은 제거되었다.

정수 평행이동을 통해 내부 객체 사이의 추이적 자기동형 작용도 구성된다.

1884–1917행은 이를 이용하여 모순을 도출한다.

## 10.4 잔존 과잉결정

### 🔴 Kill-Shot — `Non-Overdetermined`라는 서술

`Option Int`는 여전히 대칭성 외의 독립적인 이유로 v0.5 모형이 될 수 없다.

### 공격 A — 가산성

\[
|\operatorname{Option}(\mathbb Z)|=\aleph_0.
\]

이미 `no_countable_model_of_v5`에 의해 배제된다.

### 공격 B — 최소원소 부재

정수 내부 순서에는 최소원소가 없다.

그러나 v0.5는 `bot_inX`, `bot_le`를 요구한다.

`Expr`가 일반적인 정수 엄격순서와 대응하면 이 조건은 충족될 수 없다.

### 공격 C — 최대원소 부재

모든 정수 \(i\)에는 \(i+1\)이 존재한다.

따라서 내부의 추상화되지 않는 유일한 전체가 존재할 수 없다.

### 공격 D — 선형성

정수 순서는 선형이다.

`overlap_witness`가 존재할 수 없으며 별도의 제거 연산 불가능성 정리에도 걸린다.

### 공격 E — `optIntComp`의 불충분성

1830행의 정의는 모든 객체를 `none`으로 보낸다.

따라서 최대원소의 외부 조건은 충족할 수 있지만 모든 진부분의 `Comp`가 내부에 있어야 한다는 `proper_part_comp_inX`는 만족하지 못한다.

단, B3 정리 자체는 `optIntComp`를 가정하지 않으므로 이는 정리의 논리적 오류가 아니다.

### 최종 판정

| 주장 | 판정 |
|---|---|
| v0.4의 `all_inX` 모순 제거 | 🟢 |
| 평행이동 자기동형 구성 | 🟢 |
| 대칭성만을 사용하는 최종 증명 경로 | 🟢 |
| 다른 배제 이유가 없는 대조군 | 🔴 |

**증명이 대칭성 경로를 사용한다는 사실과 반례가 오직 대칭성 때문에 실패한다는 사실은 다르다.**

후자는 성립하지 않는다.

---

# 11. Goal 2 — Theorem C

## 가산 기질 배제와 물리 전체의 생존

### 🟢 Pass — 가산 기질

가산적인 `Obj`를 갖는 후보가 v0.5 구조 전체를 만족할 수 없다는 사실은 증명되었다.

따라서 v0.4에서 살아남았던 유한·가산 반례 대부분은 동일한 객체 영역으로는 재사용할 수 없다.

### 🔴 Kill-Shot — 비가산 물리 전체

그러나 다음 관계는 성립하지 않는다.

\[
|I|\ge 2^{\aleph_0}
\Rightarrow
\operatorname{Phenomenal}(I).
\]

또한 다음 관계도 성립하지 않는다.

\[
\operatorname{Physical}(I)
\Rightarrow
|I|\le\aleph_0.
\]

저장소 자체가 비가산인 `physicalV5Model`의 존재와 동형성을 제공한다.

이 모형이 실제 물리 세계를 구현한다는 증거는 없지만, 현재 구조 언어가 비가산 물리적 해석을 배제한다는 증거 역시 없다.

기수 제약은 물리성과 현상성을 분리하는 기준이 되지 못한다.

---

# 12. Goal 2 — Theorem D

## 1인칭 반-환영주의와 구조 공리의 독립성

## 12.1 정의 검토

1925–1927행에서 `EpistemicLayer`는 두 개의 추가 술어를 가진다.

\[
S(p)=\operatorname{Seems}(p),
\]

\[
M(w)=\operatorname{Immediate}(w).
\]

`AntiIllusionistGrounding`을 \(G\)라고 하면

\[
\begin{aligned}
G\iff {}&
(\exists p,\ S(p))\\
&\land
(\forall p,\ S(p)\Rightarrow
\exists w\in I,\ M(w))\\
&\land
(\forall w,\ M(w)\Rightarrow
\neg\exists u\,\operatorname{Abs}(u,w)).
\end{aligned}
\]

`ZombieIllusionism`을 \(Z\)라고 하면

\[
Z\iff\forall w\in I,\ \neg M(w).
\]

---

## 12.2 D1 — `anti_illusionist_grounding_refutes_zombie`

### 🟢 형식 / 🔴 독립적 반-환영주의 증명

1946–1953행의 정리는

\[
G\Rightarrow\neg Z
\]

를 증명한다.

그러나 첫째 조건과 둘째 조건만으로 이미

\[
\exists w\in I,\ M(w)
\]

를 얻는다.

반면

\[
Z\iff\neg\exists w\in I,\ M(w).
\]

따라서 D1은 직접적인 논리적 모순이다.

다음 요소는 전혀 사용하지 않는다.

- 칸토어 대각화
- 산술 매장
- `remove`
- `val`
- 최대원소
- `IsQ`
- `IsTotalQ`
- 세 번째 반추상화 조건

즉, 임의의 내부 영역과 두 술어에서 동일한 결과를 얻는다.

**좀비가 존재하지 않는다는 결론의 실질적인 내용은 이미 추가 전제에 들어 있다.**

이 정리를 환영주의의 독립적인 논박으로 사용하면 공리 밀수다.

조건부 정리로 사용하면 오류가 없다.

---

## 12.3 D2 — `anti_illusionist_grounding_forces_immediate_X`

### 🟢 형식 / 🟡 의미론적 전제

1957–1967행은 다음을 증명한다.

\[
G\Rightarrow M(T).
\]

증명은 내부 직접성 증인 \(w\)를 얻고 세 번째 조건을 적용하여

\[
\operatorname{IsRealInX}(w)
\]

를 확보한 후

\[
w=T
\]

를 얻는다.

수학적으로 완결된다.

그러나 세 번째 조건은 다음 의미를 갖는다.

\[
M(w)\Rightarrow
\neg\exists u\,\operatorname{Abs}(u,w).
\]

현재 구조에서 내부 직접성은 이 조건 때문에 반드시 최대원소에만 귀속된다.

즉, 직접적인 경험은 어떤 전체의 진부분일 수 없다는 강한 형이상학적 전제가 이미 들어 있다.

이를 뒷받침하는 별도의 증명은 없다.

## 12.4 신규 킬샷 — `AntiIllusionistGrounding`의 정확한 논리적 환원

### 🔴 Kill-Shot

임의의 v0.5 구조와 인식론적 확장에 대해 다음 동치가 성립한다.

\[
\boxed{
G\iff
\begin{cases}
\exists p,\ S(p),\\
M(T),\\
\forall w\in I,\ M(w)\Rightarrow w=T.
\end{cases}
}
\]

### 증명

정방향은 D2와 `unique_real_inX_v5`에서 나온다.

역방향은 모든 보임에 대해 동일한 증인 \(T\)를 사용하면 된다.

내부 직접성 객체는 \(T\)뿐이므로 추상화되지 않는다.

외부 객체는 `expr_inX` 때문에 원래 어떤 객체에게도 표현되지 않는다. 따라서 외부 직접성 역시 세 번째 조건을 위반하지 않는다.

증명 종료.

이로써 `AntiIllusionistGrounding`은 실질적으로 다음 내용을 요구한다.

1. 보임이 존재한다.
2. 최대원소는 직접적이다.
3. 내부에서 최대원소 이외의 것은 직접적이지 않다.

따라서 `Immediate derivedX`가 전혀 예상되지 않은 독립적 현상성 발견이라는 주장은 성립하지 않는다.

## 12.5 외부 객체의 직접성 누수

### 🟡 Caveat

D2의 주석은 `Immediate`가 유일하게 `derivedX`에 강제된다고 서술한다.

그러나 실제 정리문은

```lean
E.Immediate sys.derivedX
```

만을 결론으로 가진다.

다음과 같은 확장이 가능하다.

\[
M(w)\iff w=T\lor w\notin I.
\]

그러면 모든 외부 객체도 직접적이다.

그럼에도 외부 객체는 `Expr`의 대상이 될 수 없으므로 세 번째 조건을 만족한다.

따라서 정확한 유일성은 내부로 제한된다.

\[
\boxed{
G\Rightarrow
\forall w\in I,\quad M(w)\iff w=T
}
\]

전체 `Obj`에 대한 직접성의 유일성은 거짓이다.

---

## 12.6 `Seems`와 `Immediate` 사이의 연결 부재

### 🔴 Kill-Shot

둘째 조건은 다음과 같다.

\[
\forall p,\ S(p)\Rightarrow
\exists w\in I,\ M(w).
\]

존재 증인의 내용에 \(p\)가 나타나지 않는다.

따라서 보임이 하나라도 있는 경우 이 조건은 하나의 공통 직접성 증인이 존재한다는 조건으로 축약된다.

다음 관계는 전혀 정의되지 않는다.

\[
\operatorname{Grounds}(w,p).
\]

결과적으로 모든 보임은 동일한 \(T\)를 증인으로 사용하여 통과할 수 있다.

- 붉게 보임
- 고통으로 보임
- 수학적 판단으로 보임
- 환각으로 보임
- 무의미한 기호열

각각에 대한 내용별 연결을 요구하지 않는다.

현재의 `Grounding`은 보임의 내용과 직접성의 내용을 연결하지 않는다.

---

## 12.7 D3 — `functional_illusion_v5_consistent`

### 🟢 Pass

1970–1982행에서

\[
S(a)\iff a=L,
\]

\[
M(a)\iff\bot_{\mathrm{Prop}}
\]

로 정의한다.

따라서

\[
\exists p,\ S(p)
\]

이면서

\[
Z
\]

이고

\[
\neg G
\]

이다.

동일한 v0.5 기초 구조 위에서 `Seems`가 비어 있지 않으면서 직접성이 전혀 없는 확장이 존재한다.

다만 `Seems L`이 실제 기능적 자기보고나 인지 작동을 구현한다는 사실은 없다.

`functional`은 해석적 명칭이다.

## 12.8 D4 — `phenomenal_grounded_v5_consistent`

### 🟢 Pass

1985–2001행에서는

\[
S(a)\iff a=L,
\]

\[
M(a)\iff a=T
\]

로 정의한다.

따라서

\[
G\land\neg Z\land M(T)
\]

가 성립한다.

여기서도 `Immediate` 술어의 외연을 직접 지정한다.

실제 현상성을 가진 모형을 독립적으로 구현한 것은 아니다.

## 12.9 D5 — `anti_illusionist_grounding_independent_of_v5`

### 🟢 Pass — 동일 기초 구조 위 확장 독립성

2008–2013행은 정확히 다음을 증명한다.

\[
(\exists E,\ G(E))
\land
(\exists E,\ Z(E)\land\neg G(E)).
\]

두 확장은 다음 요소에서 완전히 동일하다.

- 객체 영역
- `InX`
- 격자 연산
- 제거 연산
- 표현 관계
- 평가 함수
- 산술 부호화
- 수열 매장
- 논리 객체
- 최대원소
- `Seems`의 외연

달라지는 것은 `Immediate` 술어의 외연이다.

따라서 순수 v0.5 구조와 동일한 `Seems` 해석만으로는 \(G\)와 \(\neg G\) 중 하나를 결정할 수 없다.

이는 v0.4 Section 8.7에서 요구한 확장 반례를 실제로 형식화한 것이다.

### 엄밀성의 한계

이 정리는 Lean 내부에서 두 확장의 존재를 증명한다.

별도로 정의된 형식언어의 증명론, 만족관계, 완전성 정리 등을 통한 구문적 독립성 메타정리까지 형식화한 것은 아니다.

그러나 현재 요구된 구조적 결정 불가능성을 보이기에는 두 확장의 존재로 충분하다.

## 12.10 더 강한 일반화

두 확장은 `v5BooleanModel`에만 의존하지 않는다.

임의의 v0.5 모형 \(M\)에서

\[
S(a)\iff a=L
\]

로 고정한 후

\[
M_0(a)=\mathrm{False},
\]

\[
M_1(a)\iff a=T
\]

로 두면 동일한 독립성 쌍이 생성된다.

따라서 수학적으로 다음 일반화가 성립한다.

\[
\boxed{
\forall M\models V5,\quad
\exists E_0,E_1,\quad
\neg G(E_0)\land G(E_1)
}
\]

이것은 저장소 정리보다 강한 수기 귀결이다.

### Task F 판정

- 🟢 1인칭 원리와 순수 구조의 분리.
- 🟢 동일 모형 위의 긍정·부정 확장 구성.
- 🟢 구조 공리만으로 직접성을 결정할 수 없다는 증거.
- 🔴 구조 공리로 환영주의를 반박했다는 주장.
- 🔴 독립적인 현상성 도출.

---

# 13. v0.4 기존 킬샷 전수 재판정

## 13.1 기존 반례 A–K

v0.4 보고서 Section 7.2의 반례 목록을 기준으로 한다.

| 번호 | 기존 반례 | v0.5 판정 | 근거 |
|---|---|---|---|
| A | `infiniteTotalModel` | 🟢 배제 | 가산 영역 |
| B | 상수 평가 무한 스타 | 🟢 배제 | `val` 비퇴화 및 기수 |
| C | 자연수 그래프 | 🟢 배제 | 가산 영역 |
| D | \(\omega+2\) | 🟢 배제 | 선형순서 및 가산성 |
| E | 무한 카운터 상태 공간 | 🟢 배제 | 표준 가산 상태공간 |
| F | 정지한 튜링 머신 구성 | 🟢 배제 | 표준 유한 지지 구성 |
| G | 유한 이진 문자열 집합 | 🟢 배제 | 가산성 |
| H | PA 유한 구문 집합 | 🟢 배제 | 가산성 |
| I | 무한 중간층 `IsQ` | 🔴 변형 생존 | `bridgeSet` 및 무한 꼬리 집합 |
| J | 자기고리를 추가한 `¬ Expr` | 🟢 원형 배제 | `expr_irrefl` |
| K | `physicalTotalInfModel` | 🔴 비가산 변형 생존 | `physicalV5Model` |

기존 가산 반례가 그대로 살아남았다는 주장은 틀리다.

그러나 그 반례들이 보여주었던 비현상적 정적 구조의 수용 가능성은 유지된다.

## 13.2 기존 핵심 킬샷

| v0.4 공격 | v0.5 재판정 |
|---|---|
| 임의의 엄격 부분순서 수용 | 🟢 차단 |
| 모든 유한·가산 모델 수용 | 🟢 차단 |
| 순수 선형순서 수용 | 🟢 차단 |
| 상수 평가 함수 | 🟢 차단 |
| 항등 평가 함수 | 🟢 차단 |
| `¬ Expr` 기반 생존 | 🟢 원형 차단 |
| 수정된 절제 공식 | 🔴 부분 생존에서 정확히 부활 |
| Cardinality-Only Fiat | 🟡 산술 추가, 사후 부착 가능 |
| Star-Root Fiat | 🔴 최대원소 사전 강제로 이동 |
| 국소 `IsQ`의 비유일성 | 🔴 생존 |
| 무한 퇴행 | 🔴 생존 |
| 비균질 물리 전체 | 🔴 생존 |
| 구조 동형 식별 불가능성 | 🔴 생존 및 형식화 |
| 1인칭 술어의 독립성 | 🟢 형식화 / 🔴 식별 목표 미달 |

---

# 14. Section 8 과제 A–F 최종 채점

| 과제 | 형식적 이행 | 본질적 해결 | 판결 |
|---|---|---|---|
| A. 실제 내부 산술 | 자연수 부분대수 | 구문·증명·평가 연결 없음 | 🟡 |
| B. 절제의 독립적 의미론 | 제거 연산 및 구조 배제 | 부분 생존 환원, 물리 동역학 없음 | 🔴 |
| C. 자기평가와 고정점 구분 | 상수·항등 배제 | 최대원소 판별 함수 생존 | 🔴 |
| D. 지정 전체의 독립적 도출 | `X` 필드 삭제 및 유일성 | 최대원소 존재 사전 강제 | 🔴 |
| E. 비동형 현상적·물리적 후보 | 동형 장벽 증명 | 비동형 후보의 독립적 구성 없음 | 🔴 |
| F. 형식언어의 식별 한계 | 동일 구조 위 독립성 쌍 | 조건부 불가능성 입증 | 🟢 |

과제 F는 요구된 한계를 입증하는 방향에서 달성되었다.

그러나 그 달성 자체가 기존 Goal 2의 긍정적 식별 목표에는 부정적인 결과다.

---

# 15. v0.2 → v0.3 → v0.4 → v0.5 종합 비교

| 검증 항목 | v0.2 | v0.3 | v0.4 | v0.5 |
|---|---|---|---|---|
| 공개 정리 | 35 | 26 | 67 | 96 |
| 비공개 정리 | 0 | 0 | 8 | 0 |
| 공개 감사 누락 | 0 | 0 | 0 | 0 |
| CI 커널 검증 | 🟢 | 🟢 | 🟢 | 🟢 |
| 내부 영역 구분 | 없음 | 🟢 | 🟢 | 🟢 |
| 내부 실재 유일성 | 🔴 | 🟢 | 🟢 | 🟢 |
| 외부 실재 누수 차단 | 🔴 | 🔴 | 🟢 | 🟢 |
| 원시 `X` 제거 | 🔴 | 🔴 | 🔴 | 🟢 |
| `L ≠ X` 독립 유도 | 🔴 | 🔴 | 🔴 | 🟢 |
| 최대원소 사전 강제 제거 | 해당 없음 | 🔴 | 🔴 | 🔴 |
| `IsQ` 단독 유일성 | 🔴 | 🔴 | 🔴 | 🔴 |
| `IsTotalQ` 유일성 | 없음 | 없음 | 없음 | 🟢 |
| 유한 모델 전면 배제 | 🔴 | 🔴 | 🟢 | 🟢 |
| 가산 모델 전면 배제 | 🔴 | 🔴 | 🔴 | 🟢 |
| 유한 순환 배제 | 🔴 | 🔴 | 🟢 | 🟢 |
| 무한 퇴행 배제 | 🔴 | 🔴 | 🔴 | 🔴 |
| 선형순서 전면 배제 | 🔴 | 🔴 | 🔴 | 🟢 |
| 상수 평가 함수 배제 | 🔴 | 🔴 | 🔴 | 🟢 |
| 항등 평가 함수 배제 | 🔴 | 🔴 | 🔴 | 🟢 |
| 단순 판별 함수 배제 | 🔴 | 🔴 | 🔴 | 🔴 |
| 실제 자기표현 평가 | 🔴 | 🔴 | 🔴 | 🔴 |
| 원시 생존 관계 제거와 절제 도출 | 없음 | 🔴 | 🔴 | 🟢 |
| 부분 생존 자동 공식 배제 | 없음 | 🔴 | 🔴 | 🔴 |
| 독립적 물리 개입 의미론 | 없음 | 🔴 | 🔴 | 🔴 |
| 자연수 단사 매장 | 없음 | 없음 | 🟢 | 🟢 |
| 산술 연산 보존 | 없음 | 없음 | 🔴 | 🟢 |
| 내부 형식 구문과 증명가능성 | 🔴 | 🔴 | 🔴 | 🔴 |
| 칸토어 대각화 | 없음 | 없음 | 없음 | 🟢 |
| 구조적 동형 장벽 | 없음 | 없음 | 🟢 | 🟢 |
| 무표지 자기동형 전체 고정 | 없음 | 미형식화 | 🟢 | 🟢 |
| `all_inX` 대조군 결함 제거 | 해당 없음 | 해당 없음 | 🔴 | 🟢 |
| 과잉결정 없는 정수 대조군 | 해당 없음 | 해당 없음 | 🔴 | 🔴 |
| 인식론적 확장 독립성 | 없음 | 없음 | 없음 | 🟢 |
| 비가산 정적 집합 모형 배제 | 🔴 | 🔴 | 🔴 | 🔴 |
| 물리 전체 배제 | 🔴 | 🔴 | 🔴 | 🔴 |
| 현상성과 비현상성의 독립적 식별 | 🔴 | 🔴 | 🔴 | 🔴 |

---

# 16. 신규 킬샷 요약

이번 재심사에서 확인한 핵심적인 추가 공격은 다음과 같다.

| 번호 | 공격 | 결과 |
|---|---|---|
| K1 | `Expr`와 엄격 부분순서의 동치 | 추상화의 순서론적 환원 |
| K2 | \(T=\operatorname{rem}(\bot)\) | 최대원소 사전 강제 |
| K3 | `SurvivesPartial ↔ a ≠ u ∧ ¬ Abs u a` | v0.4 수정 공식의 완전 부활 |
| K4 | 임의의 자연수 단사 매장에 산술 부착 | 산술의 독립적 발생 차단 |
| K5 | 최대원소 판별 `val` | 자기평가 의미론 미확보 |
| K6 | `Comp`를 최대원소 외부 표식으로 치환 | `IsTotalQ` 유일성의 사전 강제 |
| K7 | 무한히 많은 국소 `IsQ` 고정점 | 국소 식별 실패 |
| K8 | `Option Int`의 가산성·양 끝점 부재 | 과잉결정 잔존 |
| K9 | `AntiIllusionistGrounding`의 최대원소 직접성 환원 | 반-환영주의 전제 의존 |
| K10 | 외부 `Immediate` 허용 | 전체 객체에 대한 직접성 유일성 실패 |
| K11 | 모든 v0.5 모형의 인식론적 양립 확장 | 구조만으로 현상성 결정 불가능 |
| K12 | `FinCofin × P(S)` 일반 반례 | 비가산 정적 모형의 광범위한 생존 |

---

# 17. 최종 선고

## 17.1 🟢 Pass — 수학적으로 성립하는 결과

다음 결과는 승인한다.

1. 지정 커밋의 Lean 4.16.0 CI 검증 성공.
2. 공개 정리 224개 전수 감사 및 `sorryAx` 의존성 0건.
3. v0.5 공개 정리 96개, 비공개 정리 0개.
4. 원시 `X` 필드 삭제와 최대원소의 유일성 증명.
5. 칸토어 대각화를 통한 모든 가산 객체 영역 배제.
6. 세 원소 이상의 유계 선형순서에 대한 제거 연산 불가능성.
7. 자연수 덧셈·곱셈을 보존하는 부분대수.
8. 상수 및 항등 평가 함수 배제.
9. 국소 `IsQ`와 전역 `IsTotalQ`의 구별.
10. 비가산 구조의 동형 불변성 장벽.
11. 무표지 관계 자기동형의 최대원소 고정.
12. 동일한 기초 구조 위 인식론적 확장의 독립성.

## 17.2 🟡 Caveat — 해석에 제한이 필요한 결과

- 최대원소는 순서론적 공리에서 강제된다.
- 비가산성은 무한 이진 수열의 단사 매장으로 사전 요구된다.
- 산술 연산은 자연수 코드 위에 고전적으로 부착할 수 있다.
- 제거 연산은 모형을 제한하지만 동역학을 제공하지 않는다.
- `val`의 비퇴화는 자기인식을 보장하지 않는다.
- `IsTotalQ`의 유일성은 외부 경계 공리에 의존한다.
- `Option Int`는 여전히 여러 독립적인 이유로 실패한다.
- 인식론적 독립성의 형식화는 추가 술어의 해석과 관련된 모형론적 결과다.

## 17.3 🔴 Kill-Shot — 현상적 의식의 독립적 3인칭 식별

현재 이론이 제공하는 가장 직접적인 귀결은 다음과 같다.

\[
\boxed{
\operatorname{IsTotalQ}(a)
\iff
a=\max(I)
}
\]

동시에 동일한 구조에서

\[
\boxed{
\exists E_0,E_1,\quad
\neg\operatorname{Immediate}_{E_0}(T)
\land
\operatorname{Immediate}_{E_1}(T)
}
\]

가 성립한다.

따라서 `IsTotalQ`가 참이라는 사실만으로 `Immediate`가 참이라는 결론을 얻을 수 없다.

실제로 `functionalIllusionLayer`에서

\[
\operatorname{IsTotalQ}(T)
\land
\neg\operatorname{Immediate}(T)
\]

가 성립한다.

반대로 `phenomenalGroundedLayer`에서는

\[
\operatorname{IsTotalQ}(T)
\land
\operatorname{Immediate}(T)
\]

가 성립한다.

두 경우의 3인칭 구조는 완전히 동일하다.

따라서 순수 구조 공리의 집합을 \(\Gamma_{V5}\)라고 할 때 자유로운 인식론적 확장에 대해

\[
\boxed{
\Gamma_{V5}
\not\models
\operatorname{Immediate}(T)
}
\]

이며

\[
\boxed{
\Gamma_{V5}
\not\models
\neg\operatorname{Immediate}(T)
}
\]

이다.

이것이 최종적인 식별 한계다.

---

## 최종 판결문

**v0.5는 비가산 부분순서·격자 구조에 산술 부분대수, 제거 연산, 축소 평가 함수, 유일한 최대원소 및 인식론적 확장을 결합한 형식 이론으로서 검증에 통과한다.**

**현상적 의식을 독립적인 3인칭 구조만으로 식별하는 이론으로서는 기각한다.**

기각의 결정적 근거는 Lean 증명의 오류가 아니다. 동일한 구조적 사실을 모두 유지하면서 직접성의 긍정과 부정을 각각 실현할 수 있다는 사실이다.

이 한계는 v0.5 자체의 정리로 확인된다.

---

*감사 환경은 읽기 전용이므로 저장소에 `codex_audit_report_v5.md` 파일을 생성하지 않았다. 위 본문이 한국어 Markdown 감사 보고서 전문이다.*