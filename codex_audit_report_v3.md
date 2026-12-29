# 적대적 재심사 보고서 — `QualiaAbstractionV3.lean`

**심사 대상** v0.3 `TotalSystem`  
**비교 기준** v0.1 적대적 감사 보고서 및 v0.2 형식화 반례  
**심사 원칙** Player ≠ Referee  
**최종 판정** 🔴 **Kill-Shot — 현상적 실재의 식별 이론으로서는 여전히 기각**

---

# 0. 최종 판결표

## 0.1 종합 판결

v0.3은 v0.1의 핵심 문제였던 **내부 실재의 존재성과 유일성**을 수학적으로 해결했다.

그러나 해결 방법은 매우 강한 구조적 가정을 도입하는 것이었다. 그리고 그 가정을 만족하는 극도로 단순한 반례가 존재한다.

가장 치명적인 결과는 다음 다섯 가지다.

1. **기존 v0.2의 2비트 부분 조회표조차 `InX`를 적절히 선택하면 그대로 살아남는다.**
2. **완전 2비트 스타 회로는 `TotalSystem`의 모든 공리를 만족한다.**
3. **저자 자신의 `totalToyModel`에서 화살표 하나의 방향만 뒤집으면 `IsQ`와 `IsReal`의 2×2 독립성이 단일 모델에서 완전히 복원된다.**
4. **제거 테스트는 임의의 `Expr`에 대해 자동으로 만족시키는 확장이 존재한다.**
5. **`X = Q`와 `X = P_total`만 남았다는 주장은 거짓이다. 임의의 적절한 유한 관계 구조도 후보로 남는다.**

다만 v0.3에서 실제로 새롭게 확보된 강한 결과도 있다.

\[
\boxed{
\forall a,\quad
(IsReal(a)\land IsQ(a))\iff a=X
}
\]

이 명제는 **외부까지 포함하는 전역 명제**이며 v0.3 공리계에서 증명 가능하다.

따라서 저자가 확보한 수학적 성과와 확보하지 못한 철학적 성과를 정확히 분리해야 한다.

---

## 0.2 v0.1 vs v0.3 대조표

| 심사 항목 | v0.1 / v0.2 | v0.3 | 판정 |
|---|---|---|---|
| Lean 커널 검증 | 최초 감사 당시 미확인, 이후 CI 검증 | 제공된 CI 결과상 통과 | 🟢 Pass |
| `Abs` 비대칭성 | 성립 | 성립 | 🟢 Pass |
| `IsQ` 정의에서 `IsReal` 직접 사용 배제 | 성립 | 성립 | 🟢 Pass |
| `X`의 실재성 | 별도 전제 필요 | 공리계에서 도출 | 🟢 Pass |
| 내부 실재 존재성 | 보장 실패 | 보장 | 🟢 Pass |
| 내부 실재 유일성 | 보장 실패 | 보장 | 🟢 Pass |
| 전역 실재 유일성 | 실패 | 여전히 실패 | 🔴 Kill-Shot |
| 전역 `IsReal ∧ IsQ` 유일성 | 실패 | 증명 가능 | 🟢 Pass |
| `IsQ` 자체의 유일성 | 실패 | 여전히 실패 | 🔴 Kill-Shot |
| 기존 2비트 부분 LUT 완전 배제 | 실패 | 특정 내부 영역에서만 배제 | 🔴 Kill-Shot |
| 완전 2비트 스타 LUT 배제 | 실패 | 실패 | 🔴 Kill-Shot |
| 실재가 전혀 없는 모델 배제 | 실패 | 성공 | 🟢 Pass |
| 방향적 3-사이클 자체 배제 | 실패 | 실패 | 🔴 Kill-Shot |
| 내부 2×2 독립성 배제 | 실패 | 성공 | 🟢 Pass |
| 전역 2×2 독립성 배제 | 실패 | 실패 | 🔴 Kill-Shot |
| `FalsifierS`의 실재성 반증 | 성립 | 성립 | 🟢 Pass |
| `FalsifierS`의 `IsQ` 반증 | 실패 | 실패 | 🔴 Kill-Shot |
| 제거 의존성의 형식적 강제 | 없음 | 성립 | 🟢 Pass |
| 제거 의존성의 물리적 독립성 | 없음 | 없음 | 🔴 Kill-Shot |
| 현상적 전체와 물리적 전체의 구별 | 실패 | 실패를 인정 | 🟡 Caveat |
| 비현상적 구조의 일반적 배제 | 실패 | 실패 | 🔴 Kill-Shot |

---

## 0.3 요청한 6대 공격의 최종 판정

| 번호 | 공격 대상 | 판정 | 핵심 이유 |
|---|---|---|---|
| 1 | 기존 킬샷 차단 | 🟡 Caveat | 일부 구조는 정확히 차단했으나 반례의 핵심 현상이 재현됨 |
| 2 | 완전 2비트 스타 회로 | 🔴 Kill-Shot | 모든 공리를 만족하는 구체적 회로 존재 |
| 3 | Star-Root Fiat | 🔴 Kill-Shot | 내부 지배적 루트를 공리화하여 핵심 결과를 확보 |
| 4 | 외부 실재 및 복수 `IsQ` | 🔴 Kill-Shot | 전역 2×2 독립성 복원 가능 |
| 5 | 제거 테스트 자명화 | 🔴 Kill-Shot | 임의 관계에 대한 자동 확장 가능 |
| 6 | 열린 최전선 | 🔴 Kill-Shot | 후보가 두 개로 축소되지 않았으며 일반적 동형성 주장도 거짓 |

---

## 0.4 검증 범위

다음 네 파일을 현재 워크스페이스에서 직접 읽었다.

- [QualiaAbstractionV3.lean](./QualiaAbstractionV3.lean)
- [QualiaAbstraction.lean](./QualiaAbstraction.lean)
- [codex_audit_report.md](./codex_audit_report.md)
- [AuditAxioms.lean](./AuditAxioms.lean)

추가로 유한 모델에 대한 독립적인 전수검사를 JavaScript로 실행했다.

**주의할 사항이 두 가지 있다.**

첫째, `TotalSystem`의 실제 선언을 세면 데이터 필드 9개와 증명 의무 10개다. `12/12`는 철학적 Piece 분류로 이해할 수 있지만, Lean 구조체에 12개의 독립적인 증명 필드가 선언되어 있지는 않다.

둘째, 현재 로컬 환경에는 `lean`과 `lake` 실행 명령이 없었다. 기존 파일의 커널 통과는 요청자가 제공한 CI 검증 사실을 전제로 채택한다. 아래 신규 Lean 코드는 수학적으로 구성한 **미컴파일 증명 스케치**다. 유한 관계표 검사는 별도로 실제 실행했다.

---

# 1. v0.1 킬샷 반례 차단 여부

## 판정 — 🟡 Caveat

먼저 v0.3에서 사용되는 핵심 관계를 단순화하겠다.

\[
I(a):=InX(a)
\]

\[
A(a,b):=Expr(a,b)\land\neg Expr(b,a)
\]

\[
R(a):=\forall u,\neg A(u,a)
\]

\[
S(a):=\exists u,A(u,a)
\]

\[
Q(a):=
val(a)=a
\land\neg Handle(a,Comp(a))
\land A(a,L)
\]

그리고 v0.3의 핵심 공리는 다음과 같다.

\[
\boxed{
\forall a,\quad I(a)\land a\neq X\Rightarrow A(X,a)
}
\tag{T}
\]

\[
\boxed{
\forall e,a,\quad
\neg I(e)\land I(a)\Rightarrow\neg A(e,a)
}
\tag{E}
\]

결국 모든 내부 진부분은 `X`로부터 직접 화살표를 받아야 하며, 외부에서는 내부를 향한 방향적 추상화가 금지된다.

이 두 공리가 대부분의 새로운 결론을 만들어낸다.

---

## 1.1 기존 `twoBitCircuitSystem` — 완전 배제 실패

**판정 — 🔴 Kill-Shot**

[기존 v0.2 모델](./QualiaAbstraction.lean#L298-L338)은 다음 구조다.

| 객체 | 비트 |
|---|---|
| \(X\) | 00 |
| \(L\) | 01 |
| \(U\) | 10 |
| \(E\) | 11 |

\[
Expr(a,b)\iff a=00\land b=01
\]

\[
Comp(a)=\operatorname{NOT}_{2bit}(a)
\]

\[
Handle=Expr,\qquad val=id
\]

관계표는 다음과 같다.

| Expr | 00 | 01 | 10 | 11 |
|---|---:|---:|---:|---:|
| 00 | 0 | 1 | 0 | 0 |
| 01 | 0 | 0 | 0 | 0 |
| 10 | 0 | 0 | 0 | 0 |
| 11 | 0 | 0 | 0 | 0 |

v0.3의 [Theorem 11](./QualiaAbstractionV3.lean#L186-L193)은 다음 사실을 증명한다.

\[
10\neq00
\land
\neg A(00,10)
\]

맞다.

따라서 다음 조건을 추가하면 부분 조회표는 탈락한다.

\[
I(10)
\]

그런데 **누가 `10`이 내부라고 증명했는가?**

`TotalSystem`에는 그러한 공리가 없다.

### 반격 모델

다음과 같이 선언한다.

\[
InX=\{00,01\}
\]

\[
X^c=\{10,11\}
\]

나머지는 v0.2의 `twoBitCircuitSystem`을 그대로 유지한다.

제거 술어만 저자 자신의 방식대로 추가한다.

\[
SurvivesWithout(a,u):=\neg Expr(u,a)
\]

그러면 다음과 같다.

| 공리 | 결과 |
|---|---|
| `x_in_X` | 00 내부 |
| `l_in_X` | 01 내부 |
| `l_ne_X` | 01 ≠ 00 |
| `val_X` | 항등함수 |
| `expr_not_comp` | 01 ≠ 11 |
| `total_abstracts_parts` | 유일한 진부분 01로 화살표 존재 |
| `comp_X_exterior` | 11 외부 |
| `inX_no_handle_exterior` | 외부로 가는 화살표 없음 |
| `exterior_no_abs_inX` | 외부에서 출발하는 화살표 없음 |
| `abs_implies_removal_dep` | 정의에 의해 성립 |

**전부 통과한다.**

실제로 기존 네 객체의 모든 `InX` 선택지 \(2^4=16\)개를 전수검사했다. 기존 필드들을 고정했을 때 통과하는 선택지는 정확히 하나였다.

\[
\boxed{InX=\{00,01\}}
\]

v0.3의 Theorem 11은 참이다. 그러나 그 정리에서 기존 부분 조회표의 전면 배제는 따라오지 않는다.

게다가 해당 정리의 명제 자체에는 `TotalSystem`이나 `InX`가 등장하지 않는다.

**저자는 부분 조회표가 특정 영역 선택과 충돌한다는 사실을 증명했다. 부분 조회표가 `TotalSystem`으로 확장될 수 없다는 사실은 증명하지 못했다.**

---

## 1.2 `multiQSystem` — 정확한 원본 반례 차단 성공

**판정 — 🟢 Pass**

기존 모델의 화살표는 다음 세 개다.

```text
00 → 01
11 → 01
00 → 10
```

기존 모델에서 `00`과 `11`은 모두 `IsReal ∧ IsQ`였다.

v0.3에서는 다음이 강제된다.

\[
I(01)
\]

\[
\neg I(11)
\]

두 번째는 다음 관계 때문이다.

\[
Comp(00)=11
\]

그런데 기존 모델은

\[
A(11,01)
\]

을 만족한다.

이는 외부에서 내부로 향하는 방향적 추상화이므로 `exterior_no_abs_inX`와 직접 충돌한다.

따라서 기존 `multiQSystem`은 확장할 수 없다.

또한 이 결과는 특정 비트 배치에 국한되지 않는다.

외부 객체 \(e\)가 `IsQ`라면

\[
Q(e)\Rightarrow A(e,L)
\]

이고 `L`은 내부이므로 모순이다.

따라서

\[
Q(e)\Rightarrow I(e)
\]

가 성립한다.

여기에 내부 실재 유일성을 적용하면

\[
\boxed{R(e)\land Q(e)\Rightarrow e=X}
\]

이다.

**두 개의 서로 다른 `IsReal ∧ IsQ` 객체가 존재하는 반례는 v0.3에서 일반적으로 차단되었다.**

이것은 실제 개선이다.

다만 복수의 `IsReal`만 존재하는 경우와 복수의 `IsQ`만 존재하는 경우는 여전히 가능하다.

---

## 1.3 `cycle3System` — 실재 부재 차단 성공, 순환 구조 차단 실패

**판정 — 🟡 Caveat**

기존 모델은 다음과 같다.

```text
a → b → c → a
```

모든 객체가 들어오는 화살표를 받으므로

\[
\forall r,\neg R(r)
\]

이다.

v0.3에서는 `X_isReal`이 성립하므로 이 모델은 확장할 수 없다.

여기까지는 성공이다.

그러나 방향적 추상화의 순환 자체는 그대로 허용된다.

### 신규 반례

\[
Obj=\{X,L,B,C,E\}
\]

\[
InX=\{X,L,B,C\}
\]

관계는 다음과 같다.

```text
       X
     ↙ ↓ ↘
    L  B  C

    L → B → C → L
```

정확한 간선 집합은 다음과 같다.

\[
Expr=
\{
(X,L),(X,B),(X,C),
(L,B),(B,C),(C,L)
\}
\]

그리고

\[
Comp(a)=
\begin{cases}
X&a=E\\
E&\text{otherwise}
\end{cases}
\]

\[
Handle=Expr,\quad val=id
\]

\[
SurvivesWithout(a,u)=\neg Expr(u,a)
\]

로 둔다.

모든 공리를 만족한다.

그런데

\[
A(L,B)\land A(B,C)\land A(C,L)
\]

이다.

따라서 v0.3에서도 다음 성질은 보장되지 않는다.

- 비순환성
- 추이성
- 엄격한 계층 구조
- 정초성
- 독립적인 인과적 위계

특히 제거 관계를 실제 존재 의존성으로 읽으면 이상한 결과가 발생한다.

\[
L\text{ 제거}\Rightarrow B\text{ 소멸}
\]

\[
B\text{ 제거}\Rightarrow C\text{ 소멸}
\]

\[
C\text{ 제거}\Rightarrow L\text{ 소멸}
\]

동시에 각 방향에 대한 역방향 생존도 요구된다.

현재 공리계는 제거의 연쇄 효과를 규정하지 않으므로 형식적 모순은 없다.

**루트의 존재는 그래프 전체의 비순환성을 보장하지 않는다.**

---

## 1.4 `quadrantSystem` — 기존 모델 차단, 핵심 반례 복원 가능

**판정 — 🔴 Kill-Shot**

v0.2의 원본은 다음과 같다.

```text
qReal → L
out → qFake → L
```

`qFake`가 `IsQ`이므로 내부여야 한다.

그러면

\[
A(X,qFake)
\]

가 필요하다.

기존 관계표에는 이 간선이 없다.

게다가 `out`은 `Comp X`이므로 외부인데

\[
A(out,qFake)
\]

도 외부 공리 위반이다.

따라서 기존 `quadrantSystem` 자체는 차단된다.

그러나 핵심 반례였던 **네 사분면의 동시 실현**은 다른 관계표로 복원된다.

```text
X → B → L
└──────→ L

E    (고립)
```

| 객체 | `IsQ` | `IsReal` |
|---|---:|---:|
| X | 참 | 참 |
| B | 참 | 거짓 |
| E | 거짓 | 참 |
| L | 거짓 | 거짓 |

모든 v0.3 공리를 만족한다.

상세 증명은 제4절에서 제시한다.

---

## 1.5 기존 반례 전수검사 결과

기존 모델의 `Expr`, `Handle`, `Comp`, `val`, `X`, `L`을 고정하고 가능한 모든 `InX`를 검사했다. 제거 술어는 저자의 자동 확장 방식을 사용했다.

| 모델 | 검사한 내부 영역 수 | 통과 수 | 결과 |
|---|---:|---:|---|
| 기존 부분 LUT | 16 | **1** | 생존 |
| 기존 `multiQSystem` | 16 | 0 | 차단 |
| 기존 `cycle3System` | 8 | 0 | 차단 |
| 기존 `quadrantSystem` | 16 | 0 | 차단 |
| 신규 완전 스타 LUT | 16 | **1** | 생존 |
| 신규 사분면 모델 | 16 | **1** | 생존 |

원본 반례 네 개 가운데 세 개는 원본 관계를 고정하면 차단된다.

그러나 원본 부분 LUT가 살아남고, 사분면 현상도 매우 작은 수정으로 복원된다.

---

# 2. 신규 킬샷 #1 — 완전 2비트 스타 그래프

## 판정 — 🔴 Kill-Shot

이제 저자에게 가장 유리한 조건을 허용하겠다.

`10`까지 반드시 내부에 포함하도록 하겠다.

\[
InX=\{00,01,10\}
\]

그래도 반례가 성립한다.

## 2.1 모델 정의

\[
Obj=\mathbb B^2
\]

\[
X=00,\quad L=01,\quad P=10,\quad E=11
\]

\[
InX(a)\iff a\neq11
\]

\[
val(a)=a
\]

\[
Comp(a)=\operatorname{NOT}_{2bit}(a)
\]

\[
Expr(a,b)\iff
a=00\land(b=01\lor b=10)
\]

\[
Handle=Expr
\]

\[
SurvivesWithout(a,u)\iff\neg Expr(u,a)
\]

그래프는 다음과 같다.

```text
            00 = X
           ↙      ↘
       01 = L    10 = P

       11 = E   (외부)
```

### 완전 관계표

| Expr | 00 | 01 | 10 | 11 |
|---|---:|---:|---:|---:|
| 00 | 0 | 1 | 1 | 0 |
| 01 | 0 | 0 | 0 | 0 |
| 10 | 0 | 0 | 0 | 0 |
| 11 | 0 | 0 | 0 | 0 |

### 보완 함수

| \(a\) | \(Comp(a)\) |
|---|---|
| 00 | 11 |
| 01 | 10 |
| 10 | 01 |
| 11 | 00 |

추가로 다음 강한 성질까지 만족한다.

\[
\forall a,\ Comp(a)\neq a
\]

\[
\forall a,\ Comp(Comp(a))=a
\]

따라서 보완 함수의 비자기성과 대합성을 추가해도 이 반례는 제거되지 않는다.

---

## 2.2 모든 증명 의무 확인

| 번호 | Lean 증명 필드 | 검증 |
|---|---|---|
| 1 | `x_in_X` | 00 ≠ 11 |
| 2 | `l_in_X` | 01 ≠ 11 |
| 3 | `l_ne_X` | 01 ≠ 00 |
| 4 | `val_X` | id 00 = 00 |
| 5 | `expr_not_comp` | 00의 목적지 01, 10은 모두 11과 다름 |
| 6 | `total_abstracts_parts` | 00→01, 00→10 존재, 역방향 없음 |
| 7 | `comp_X_exterior` | Comp 00 = 11 |
| 8 | `inX_no_handle_exterior` | 11로 향하는 간선 없음 |
| 9 | `exterior_no_abs_inX` | 11에서 출발하는 간선 없음 |
| 10 | `abs_implies_removal_dep` | 제거 술어 정의로 성립 |

**10/10 통과.**

Piece별 철학적 해석을 제외하면 `TotalSystem` 구조체가 요구하는 형식 조건을 하나도 위반하지 않는다.

---

## 2.3 제거 테스트까지 포함한 관계표

행은 생존 대상 \(a\), 열은 제거 대상 \(u\)다.

| `SurvivesWithout` | 00 제거 | 01 제거 | 10 제거 | 11 제거 |
|---|---:|---:|---:|---:|
| 00 | 1 | 1 | 1 | 1 |
| 01 | 0 | 1 | 1 | 1 |
| 10 | 0 | 1 | 1 | 1 |
| 11 | 1 | 1 | 1 | 1 |

`X`를 제거하면 두 진부분이 모두 사라지고, 진부분을 제거해도 `X`는 생존한다.

형식적으로 완벽하다.

그런데 자기 자신을 제거해도 자기 자신이 생존한다.

\[
\forall a,\ SurvivesWithout(a,a)
\]

이 문제는 제5절에서 다시 다룬다.

---

## 2.4 최종 검사 결과

| 객체 | Check 1 | Check 2 | Check 3 | `IsQ` | `IsReal` | `FalsifierS` |
|---|---:|---:|---:|---:|---:|---:|
| 00 | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ |
| 01 | ✓ | ✓ | ✗ | ✗ | ✗ | ✓ |
| 10 | ✓ | ✓ | ✗ | ✗ | ✗ | ✓ |
| 11 | ✓ | ✓ | ✗ | ✗ | ✓ | ✗ |

따라서 다음 결과가 모두 성립한다.

\[
\boxed{IsQ(00)}
\]

\[
\boxed{IsReal(00)}
\]

\[
\boxed{\neg FalsifierS(00)}
\]

\[
\boxed{IsCompleteInX(00)}
\]

\[
\boxed{\forall a,\ I(a)\land R(a)\Rightarrow a=00}
\]

v0.3이 확보한 핵심 정리들을 이 회로가 전부 상속한다.

---

## 2.5 실제 조합논리식

입력을 네 개의 비트로 둔다.

\[
a=(a_1,a_0),\qquad z=(z_1,z_0)
\]

그러면 `Expr`는 다음 부울식이다.

\[
\boxed{
Expr(a,z)=
\neg a_1\land\neg a_0\land(z_1\oplus z_0)
}
\]

그 밖의 필드도 조합논리로 구현할 수 있다.

```text
InX(a)        = NOT (a1 AND a0)
Expr(a,z)     = NOT a1 AND NOT a0 AND (z1 XOR z0)
Handle(a,z)   = Expr(a,z)
Comp(a)       = (NOT a1, NOT a0)
val(a)        = a
Survive(a,u)  = NOT Expr(u,a)
```

객체 하나를 표현하는 데 2비트가 필요하고, 이항 관계를 조회할 때 입력 4비트가 필요하다.

기억, 학습, 시간적 상태 변화, 자율성, 자기보고, 감각 입력을 요구하는 조건은 없다.

여기서 정밀하게 구별해야 한다.

이 회로에 현상적 경험이 절대로 없다는 형이상학적 사실까지 증명한 것은 아니다.

하지만 **현상적 경험에 관한 어떠한 독립적 조건도 검사하지 않고 모든 형식 검사를 통과할 수 있음**은 증명한다.

그것만으로 식별 이론에 대한 반례로 충분하다.

---

## 2.6 Lean 4 반례 스케치

아래 코드는 v0.2에서 이미 정의한 `twoBitComp`를 재사용한다.

```lean
import QualiaAbstraction
import QualiaAbstractionV3

namespace AdversarialV3

open QualiaAbstractionV3

abbrev Bit2 := Bool × Bool

def starInX (a : Bit2) : Prop :=
  a ≠ (true, true)

def starExpr (a b : Bit2) : Prop :=
  a = (false, false) ∧
    (b = (false, true) ∨ b = (true, false))

def starComp : Bit2 → Bit2 :=
  QualiaAbstraction.twoBitComp

def completeTwoBitStar : TotalSystem where
  Obj := Bit2
  InX := starInX
  Expr := starExpr
  Handle := starExpr
  val := fun a => a
  Comp := starComp
  X := (false, false)
  L := (false, true)

  x_in_X := by
    simp [starInX]

  l_in_X := by
    simp [starInX]

  l_ne_X := by decide

  val_X := rfl

  expr_not_comp := by
    intro a b h
    rcases h with ⟨ha, hb⟩
    subst a
    rcases hb with h | h
    · subst b
      decide
    · subst b
      decide

  total_abstracts_parts := by
    intro a hin hne
    obtain ⟨a₁, a₂⟩ := a
    cases a₁ <;> cases a₂ <;>
      simp [starInX, starExpr] at *

  comp_X_exterior := by
    simp [starInX, starComp,
          QualiaAbstraction.twoBitComp]

  inX_no_handle_exterior := by
    intro a e _ he h
    apply he
    rcases h with ⟨_, h | h⟩
    · subst e
      simp [starInX]
    · subst e
      simp [starInX]

  exterior_no_abs_inX := by
    intro e a he _ h
    apply he
    have hex := h.1.1
    subst e
    simp [starInX]

  SurvivesWithout := fun a u => ¬ starExpr u a

  abs_implies_removal_dep := by
    intro u a h
    exact ⟨fun hs => hs h.1, h.2⟩

theorem star_isQ :
    IsQ completeTwoBitStar (false, false) :=
  X_isQ completeTwoBitStar

theorem star_isReal :
    IsReal completeTwoBitStar (false, false) :=
  X_isReal completeTwoBitStar

theorem star_no_falsifier :
    ¬ FalsifierS completeTwoBitStar (false, false) :=
  X_no_falsifierS completeTwoBitStar

theorem star_is_complete :
    IsCompleteInX completeTwoBitStar (false, false) :=
  X_is_complete_in_X completeTwoBitStar

end AdversarialV3
```

이 코드에서 정말 중요한 부분은 마지막 네 정리다.

반례 작성자가 `IsQ`와 `IsReal`을 직접 증명할 필요조차 없다.

`TotalSystem` 인스턴스를 완성하는 순간 저자가 증명한 정리들이 반례의 합격을 보증해 준다.

---

# 3. 신규 킬샷 #2 — Star-Root Fiat

## 판정 — 🔴 Kill-Shot

핵심은 [48행](./QualiaAbstractionV3.lean#L48)이다.

```lean
total_abstracts_parts :
  ∀ a, InX a → a ≠ X →
    (Expr X a ∧ ¬ Expr a X)
```

`Abs` 정의를 대입하면 다음과 같다.

\[
\forall a\in InX\setminus\{X\},\quad A(X,a)
\]

이것은 그래프 이론적으로 매우 강한 전제다.

> 지정된 객체 X에서 모든 내부 진부분으로 직접적인 비대칭 간선이 존재한다.

루트에서 모든 점으로 도달할 수 있다는 약한 조건보다 훨씬 강하다.

---

## 3.1 `proper_part_falsified_by_S` 해부

[140~142행](./QualiaAbstractionV3.lean#L140-L142)의 증명은 다음과 같다.

```lean
⟨sys.X, sys.total_abstracts_parts a hin hne⟩
```

정리의 결론은

\[
\exists u,A(u,a)
\]

이고 공리는 이미

\[
A(X,a)
\]

를 준다.

존재 증인으로 `X`를 제출하면 끝난다.

**판정 — 형식적 Pass, 독립적 발견으로서는 Kill-Shot.**

피자, CPU, 개별 감각질 등이 제거된 이유는 그 객체들의 물리적 혹은 현상적 성질을 검사했기 때문이 아니다.

내부 진부분으로 분류되는 순간 탈락하도록 공리를 구성했기 때문이다.

---

## 3.2 `unique_real_in_X` 해부

정리의 내용은 다음과 같다.

\[
I(a)\land R(a)\Rightarrow a=X
\]

증명은 간단하다.

1. \(a\neq X\)라고 가정한다.
2. 공리 T에서 \(A(X,a)\)를 얻는다.
3. \(R(a)\)에 모순이다.
4. 따라서 \(a=X\).

여기에는 다음 요소가 전혀 필요하지 않다.

- `val`
- `Handle`
- `Comp`
- `SurvivesWithout`
- `L`
- 현상적 경험
- 물리적 인과
- 외부 공리

내부 유일성의 최대 한 개 부분은 `total_abstracts_parts` 하나에서 얻어진다.

더 약한 공리로도 충분하다.

\[
\forall a,\quad
I(a)\land a\neq X
\Rightarrow\exists u,A(u,a)
\]

현행 공리는 이보다 더 강하게 모든 증인을 `X`로 고정한다.

---

## 3.3 `X_isReal` 해부

이 정리는 앞선 두 정리보다는 실질이 있다.

증명하려는 명제는

\[
\forall u,\neg A(u,X)
\]

이다.

가능한 경우를 모두 분해한다.

| 경우 | 배제 근거 |
|---|---|
| \(u=X\) | `Abs` 비반사성 |
| \(I(u)\land u\neq X\) | 공리 T가 \(A(X,u)\)를 강제 |
| \(\neg I(u)\) | 공리 E가 \(A(u,X)\)를 금지 |

그러므로 `X_isReal`은 맞다.

다만 모든 가능한 역방향 간선을 각각의 공리로 막아두었다.

**판정 — 🟡 Caveat.**

서로 다른 공리의 결합으로 도출되는 올바른 구조적 정리다. 그 결과가 현실의 현상적 전체에 적용된다는 근거는 별개다.

---

## 3.4 `X_isQ` 해부

가장 냉혹하게 봐야 하는 정리다.

[178~181행](./QualiaAbstractionV3.lean#L178-L181)의 실제 증명은 다음과 같다.

```lean
⟨sys.val_X,
 sys.inX_no_handle_exterior sys.X (sys.Comp sys.X)
   sys.x_in_X sys.comp_X_exterior,
 X_abstracts_L sys⟩
```

`IsQ`의 세 조건을 나란히 놓겠다.

| `IsQ` 검사 | 확보 방법 |
|---|---|
| `val X = X` | `val_X`로 직접 가정 |
| `¬ Handle X (Comp X)` | 외부 처리 금지와 `Comp X` 외부 가정 |
| `Abs X L` | `L`이 내부 진부분이라는 가정과 스타 공리 |

각 조건이 공리계에 이미 배치되어 있다.

특히 주목할 사실이 있다.

\[
\boxed{\texttt{X\_isQ} \text{의 증명에는 } \texttt{X\_isReal}\text{이 사용되지 않는다.}}
\]

제거 테스트도 사용되지 않는다.

따라서 v0.3의 논증 구조는 다음과 같다.

```text
전체계 공리 ─────→ X_isReal
      │
      └────────→ X_isQ
```

두 결과는 같은 공리 묶음에서 각각 도출된다.

실재성으로부터 현상성이 발생하는 이유를 설명하는 중간 원리는 없다.

---

## 3.5 이것이 정확히 순환논증인가?

여기서는 용어를 엄격히 구분해야 한다.

| 비판 | 판정 |
|---|---|
| Lean의 순환 정의 오류 | 해당하지 않음 |
| 정리를 자기 자신의 증명에 사용 | 해당하지 않음 |
| 논리적으로 무효한 추론 | 해당하지 않음 |
| 유일성을 결론 형태 그대로 공리화 | 정확히 동일하지는 않음 |
| 유일성을 보장하는 더 강한 조건을 공리화 | 해당 |
| 현상적 전체의 지위를 독립 근거 없이 확보 | 해당 |

더구나 스타 공리는 유일한 실재의 존재보다 엄격하게 강하다.

예를 들어

```text
X → A → L
```

이라는 그래프는 `X`가 유일한 실재일 수 있지만 직접 간선 \(X\to L\)이 없으므로 스타 공리를 만족하지 않는다.

따라서

\[
\text{Star-root 조건}\Rightarrow\text{내부 유일 실재}
\]

이지만 역은 일반적으로 거짓이다.

**스타 공리는 유일성을 사실상 선취하면서 유일성에 필요하지 않은 구조까지 추가로 강제한다.**

v0.1의 정리 7에서 발견된 전제 선취 문제가 형태를 바꾸어 남아 있다.

---

# 4. 신규 킬샷 #3 — 외부 실재 누수와 `IsQ` 비유일성

## 판정 — 🔴 Kill-Shot

이 절에서는 다음 네 질문을 분리해야 한다.

| 질문 | 답변 |
|---|---|
| 외부 객체가 `IsReal`일 수 있는가? | **그렇다.** |
| 외부 객체가 `IsQ`일 수 있는가? | **불가능하다.** |
| 내부 진부분이 `IsQ`일 수 있는가? | **그렇다.** |
| X 이외의 객체가 `IsReal ∧ IsQ`일 수 있는가? | **불가능하다.** |

이 구별이 v0.3 감사의 핵심이다.

---

## 4.1 저자의 `totalToyModel`에서 `.ext`는 실재다

[원본 모델](./QualiaAbstractionV3.lean#L250-L297)의 관계표는 다음과 같다.

| Expr | totalX | logicL | part | ext |
|---|---:|---:|---:|---:|
| totalX | 0 | 1 | 1 | 0 |
| logicL | 0 | 0 | 1 | 0 |
| part | 0 | 0 | 0 | 0 |
| ext | 0 | 0 | 0 | 0 |

`.ext` 열 전체가 0이다.

따라서

\[
\forall u,\neg Expr(u,ext)
\]

이고

\[
\boxed{IsReal(ext)}
\]

이다.

동시에 `.ext`는 `L`을 추상화하지 못한다.

\[
\boxed{\neg IsQ(ext)}
\]

결과적으로 저자의 모범 모델 자체에서

\[
IsReal(totalX)\land IsReal(ext)
\]

가 성립한다.

### Lean 스케치

```lean
namespace QualiaAbstractionV3

theorem totalToy_ext_isReal :
    IsReal totalToyModel .ext := by
  intro u hu
  cases u <;> exact hu.1

theorem totalToy_ext_not_isQ :
    ¬ IsQ totalToyModel .ext := by
  intro h
  exact h.2.2.1

theorem totalToy_two_reals :
    ∃ a b : totalToyModel.Obj,
      a ≠ b ∧
      IsReal totalToyModel a ∧
      IsReal totalToyModel b := by
  exact ⟨.totalX, .ext, by decide,
         totalToy_X_isReal,
         totalToy_ext_isReal⟩

end QualiaAbstractionV3
```

이것은 `unique_real_in_X`의 반례가 아니다. 그 정리는 정확히 내부로 한정되어 있다.

하지만 전역적 실재 유일성은 저자의 모델에서조차 실패한다.

v0.1 감사 당시의 `toySystem.out` 문제가 그대로 남아 있다.

---

## 4.2 외부 객체는 `IsQ`가 될 수 없다

**판정 — 🟢 Pass**

이 부분은 저자에게 유리한 결과다.

임의의 \(q\)에 대해

\[
Q(q)\Rightarrow A(q,L)
\]

이다.

만일

\[
\neg I(q)
\]

라면

\[
I(L)
\]

이므로 외부 공리에서

\[
\neg A(q,L)
\]

을 얻는다.

모순이다.

따라서 고전논리에서

\[
\boxed{\forall q,\ Q(q)\Rightarrow I(q)}
\]

이다.

### Lean 스케치

```lean
namespace QualiaAbstractionV3

theorem isQ_implies_inX
    (sys : TotalSystem)
    {q : sys.Obj}
    (hq : IsQ sys q) :
    sys.InX q := by
  classical
  by_cases hi : sys.InX q
  · exact hi
  · exact False.elim
      (sys.exterior_no_abs_inX
        q sys.L hi sys.l_in_X hq.2.2)

theorem external_not_isQ
    (sys : TotalSystem)
    {e : sys.Obj}
    (he : ¬ sys.InX e) :
    ¬ IsQ sys e := by
  intro hq
  exact sys.exterior_no_abs_inX
    e sys.L he sys.l_in_X hq.2.2

end QualiaAbstractionV3
```

이 정리는 v0.3에 추가할 가치가 있다.

---

## 4.3 저자가 아직 명시하지 않은 전역 유일성 정리

앞선 결과와 `unique_real_in_X`를 결합하자.

\[
R(q)\land Q(q)
\]

라고 가정한다.

그러면

\[
Q(q)\Rightarrow I(q)
\]

이고

\[
I(q)\land R(q)\Rightarrow q=X
\]

이다.

반대로 \(q=X\)이면 저자가 이미 `X_isReal`과 `X_isQ`를 증명했다.

따라서

\[
\boxed{
\forall q,\quad
R(q)\land Q(q)\iff q=X
}
\]

이다.

### Lean 스케치

```lean
namespace QualiaAbstractionV3

theorem real_and_isQ_iff_X
    (sys : TotalSystem)
    (q : sys.Obj) :
    (IsReal sys q ∧ IsQ sys q) ↔
    q = sys.X := by
  constructor
  · intro h
    exact unique_real_in_X sys
      (isQ_implies_inX sys h.2) h.1
  · intro h
    subst q
    exact ⟨X_isReal sys, X_isQ sys⟩

theorem unique_real_and_isQ
    (sys : TotalSystem) :
    ∃! q : sys.Obj, IsReal sys q ∧ IsQ sys q := by
  refine ⟨sys.X, ⟨X_isReal sys, X_isQ sys⟩, ?_⟩
  intro q h
  exact (real_and_isQ_iff_X sys q).mp h

end QualiaAbstractionV3
```

이는 v0.1의 복수 `IsReal ∧ IsQ` 반례를 일반적으로 제거한다.

**이 결과는 인정한다.**

하지만 제2절의 2비트 스타 회로 또한 정확히 이 정리를 만족한다.

---

## 4.4 내부 진부분도 `IsQ`가 될 수 있다

이제 저자의 `totalToyModel`을 가져오겠다.

바꾸는 것은 간선 하나의 방향뿐이다.

### 기존 모델

```text
X → L
X → P
L → P
```

### 공격 모델

```text
X → L
X → P
P → L
```

나머지 필드는 모두 유지한다. 관계에 따라 정의된 `Handle`과 `SurvivesWithout`도 동일한 정의 방식을 유지한다.

### 공격 모델의 관계표

| Expr | X | L | P | E |
|---|---:|---:|---:|---:|
| X | 0 | 1 | 1 | 0 |
| L | 0 | 0 | 0 | 0 |
| P | 0 | 1 | 0 | 0 |
| E | 0 | 0 | 0 | 0 |

이제 \(P\)를 검사한다.

#### Check 1

\[
val(P)=P
\]

통과.

#### Check 2

\[
Comp(P)=E
\]

\[
\neg Handle(P,E)
\]

통과.

#### Check 3

\[
Expr(P,L)
\]

\[
\neg Expr(L,P)
\]

따라서

\[
A(P,L)
\]

통과.

결국

\[
\boxed{IsQ(P)}
\]

이다.

그러나

\[
A(X,P)
\]

이므로 동시에

\[
\boxed{FalsifierS(P)}
\]

이다.

따라서

\[
\boxed{
IsQ(P)\land FalsifierS(P)\land\neg IsReal(P)
}
\]

이다.

모든 v0.3 공리를 만족하는 가운데 발생한다.

---

## 4.5 단일 모델에서 2×2 독립성 완전 복원

위 모델의 네 객체를 정리하면 다음과 같다.

| | `IsReal` 참 | `IsReal` 거짓 |
|---|---|---|
| **`IsQ` 참** | X | P |
| **`IsQ` 거짓** | E | L |

네 칸이 모두 채워진다.

따라서 전역적으로

\[
IsQ\not\Rightarrow IsReal
\]

\[
IsReal\not\Rightarrow IsQ
\]

이다.

내부 영역으로 제한하면 상황이 달라진다.

\[
I(a)\land R(a)\Rightarrow Q(a)
\]

는 성립한다.

하지만

\[
I(a)\land Q(a)\Rightarrow R(a)
\]

는 여전히 거짓이다.

### Lean 4 반례 스케치

```lean
import QualiaAbstractionV3

namespace AdversarialQuadrant

open QualiaAbstractionV3

def flippedExpr : RestoredObj → RestoredObj → Prop
  | .totalX, .logicL => True
  | .totalX, .part   => True
  | .part,   .logicL => True
  | _,       _       => False

def flippedModel : TotalSystem where
  Obj := RestoredObj
  InX := restoredInX
  Expr := flippedExpr
  Handle := flippedExpr
  val := fun x => x
  Comp := restoredComp
  X := .totalX
  L := .logicL

  x_in_X := trivial
  l_in_X := trivial
  l_ne_X := by decide
  val_X := rfl

  expr_not_comp := by
    intro a b h
    cases a <;> cases b <;>
      simp [flippedExpr, restoredComp] at *

  total_abstracts_parts := by
    intro a hin hne
    cases a with
    | totalX => exact False.elim (hne rfl)
    | logicL => exact ⟨trivial, fun h => h⟩
    | part   => exact ⟨trivial, fun h => h⟩
    | ext    => exact False.elim hin

  comp_X_exterior := fun h => h

  inX_no_handle_exterior := by
    intro a e ha he
    cases a <;> cases e <;>
      simp [restoredInX, flippedExpr] at *

  exterior_no_abs_inX := by
    intro e a he ha
    cases e <;> cases a <;>
      simp [restoredInX, flippedExpr] at *

  SurvivesWithout := fun a u => ¬ flippedExpr u a

  abs_implies_removal_dep := by
    intro u a h
    exact ⟨fun hs => hs h.1, h.2⟩

theorem part_isQ :
    IsQ flippedModel .part :=
  ⟨rfl, fun h => h, ⟨trivial, fun h => h⟩⟩

theorem part_falsified :
    FalsifierS flippedModel .part :=
  proper_part_falsified_by_S flippedModel
    trivial (by intro h; cases h)

theorem part_not_real :
    ¬ IsReal flippedModel .part :=
  falsifierS_refutes_real flippedModel part_falsified

theorem ext_real :
    IsReal flippedModel .ext := by
  intro u h
  cases u <;> exact h.1

theorem ext_not_isQ :
    ¬ IsQ flippedModel .ext := by
  intro h
  exact h.2.2.1

theorem independence_2x2_v3 :
    (IsQ flippedModel .totalX ∧
      IsReal flippedModel .totalX) ∧
    (IsQ flippedModel .part ∧
      ¬ IsReal flippedModel .part) ∧
    (¬ IsQ flippedModel .ext ∧
      IsReal flippedModel .ext) ∧
    (¬ IsQ flippedModel .logicL ∧
      ¬ IsReal flippedModel .logicL) :=
  ⟨⟨X_isQ flippedModel, X_isReal flippedModel⟩,
   ⟨part_isQ, part_not_real⟩,
   ⟨ext_not_isQ, ext_real⟩,
   ⟨L_not_isQ flippedModel,
    L_not_isReal flippedModel⟩⟩

end AdversarialQuadrant
```

---

## 4.6 추가 전수검사 — 이 반례는 희귀한가?

4객체 모델에서 다음 조건을 고정했다.

- \(X=00\)
- \(L=01\)
- `val = id`
- `Handle = Expr`
- `SurvivesWithout(a,u) = ¬ Expr(u,a)`
- `Comp`는 저자의 `restoredComp`와 동일
- 내부 영역은 \(\{00,01\}\) 또는 \(\{00,01,10\}\)

가능한 이항 관계는

\[
2^{4\times4}=65,536
\]

개다.

두 내부 영역을 결합하면

\[
131,072
\]

개의 후보가 된다.

이들을 전수검사했다.

| 검사 결과 | 개수 |
|---|---:|
| 전체 후보 | 131,072 |
| 모든 공리를 만족 | 96 |
| 복수 `IsQ` 존재 | 16 |
| 단일 모델 2×2 완전 실현 | 16 |
| 전역 `IsReal` 유일 | 0 |

이 제한된 모델군에서는 유효 모델의

\[
\frac{16}{96}=\frac16
\]

이 전역 사분면 반례다.

이는 전체 `TotalSystem` 모집단에 대한 확률 추정은 아니다. 명시한 유한 탐색 공간에서의 정확한 개수다.

참고로 `Comp`를 2비트 NOT으로 고정한 별도 탐색에서는 유효 모델 80개 중 복수 `IsQ`는 0개였다. 이 특정 배치에서는 \(Comp(10)=01=L\)이므로 `expr_not_comp`가 \(10\to L\)을 금지하기 때문이다.

**어떤 보완 함수를 선택했는지에 따라 판별력이 크게 달라진다.** 현행 공리는 그 선택을 충분히 제한하지 않는다.

---

## 4.7 `FalsifierS`의 정확한 효력

현행 정의에서 언제나

\[
R(q)\iff\neg S(q)
\]

이다.

그리고

\[
S(q)\Rightarrow\neg R(q)
\]

이다.

하지만 앞선 반례가 존재하므로

\[
\boxed{S(q)\not\Rightarrow\neg Q(q)}
\]

이다.

그러나 다음 두 가지는 성립한다.

\[
S(q)\Rightarrow q\neq X
\]

\[
S(q)\Rightarrow\neg(R(q)\land Q(q))
\]

따라서 `FalsifierS`가 무엇을 반증하는지 정확히 명시해야 한다.

| 반증 대상 | 유효성 |
|---|---|
| `IsReal q` | 유효 |
| `q = X` | 유효 |
| `IsReal q ∧ IsQ q` | 유효 |
| `IsQ q` | 무효 |
| `q`가 현상적 경험을 가진다는 주장 | 현행 공리로 판정 불가 |

**`FalsifierS`는 기원성 반증기로서 성공했고, 현상성 반증기로서는 여전히 실패한다.**

---

# 5. 신규 킬샷 #4 — `SurvivesWithout`의 자명화

## 판정 — 🔴 Kill-Shot

이 부분은 개별 반례를 넘어 일반 정리로 공격할 수 있다.

[60~61행](./QualiaAbstractionV3.lean#L60-L61)의 공리는 다음과 같다.

\[
A(u,a)\Rightarrow
\neg W(a,u)\land W(u,a)
\]

여기서

\[
W(a,u):=SurvivesWithout(a,u)
\]

이다.

저자의 [294행](./QualiaAbstractionV3.lean#L294)은 다음과 같다.

```lean
SurvivesWithout := fun a u => ¬ restoredExpr u a
```

이 정의에는 실제 제거 연산이 없다.

---

## 5.1 일반 정리 — 임의의 표현 관계가 제거 테스트를 통과한다

임의의 타입 \(D\)와 임의의 관계

\[
E:D\times D\to Prop
\]

를 택한다.

다음과 같이 정의한다.

\[
W(a,u):=\neg E(u,a)
\]

이제

\[
A(u,a)
\]

라고 가정한다.

정의상

\[
E(u,a)\land\neg E(a,u)
\]

이다.

첫 번째 요구 조건은

\[
\neg W(a,u)
\]

이다.

대입하면

\[
\neg\neg E(u,a)
\]

이고 이미 \(E(u,a)\)이므로 성립한다.

두 번째 요구 조건은

\[
W(u,a)
\]

이다.

대입하면

\[
\neg E(a,u)
\]

이고 가정에 이미 포함되어 있다.

따라서

\[
\boxed{
\forall E,\ \exists W,\ 
\forall u,a,\
A_E(u,a)\Rightarrow
\neg W(a,u)\land W(u,a)
}
\]

이다.

심지어 이 증명에는 고전논리도 필요하지 않다.

### Lean 4 증명 스케치

```lean
theorem arbitrary_expr_admits_removal
    {α : Type}
    (E : α → α → Prop) :
    ∃ W : α → α → Prop,
      ∀ u a,
        (E u a ∧ ¬ E a u) →
        (¬ W a u ∧ W u a) := by
  refine ⟨fun a u => ¬ E u a, ?_⟩
  intro u a h
  exact ⟨fun hs => hs h.1, h.2⟩
```

이 일반 정리는 v0.3에 대한 가장 강한 공격 가운데 하나다.

---

## 5.2 모델 이론적 의미

제거 공리를 제외한 나머지를 만족하는 모델을 \(M\)이라고 하자.

그러면 모든 \(M\)에 대하여 제거 술어를 추가한 확장 모델 \(M'\)가 존재한다.

\[
\boxed{
\forall M\models T_{\text{without removal}},
\quad
\exists M'\models T_{\text{with removal}}
}
\]

기존 필드에는 아무런 변경도 가할 필요가 없다.

따라서 제거 술어를 자유롭게 선택할 수 있는 현재 설정에서는 **기존 관계 구조의 허용 범위가 단 하나도 줄어들지 않는다.**

다만 독립적으로 정해진 `SurvivesWithout` 값까지 주어진 구조라면 제약은 실제로 발생한다. 공리는 그 값과 `Expr`의 불일치를 배제한다.

문제는 그러한 독립적인 값을 생성하거나 정당화하는 규칙이 없다는 것이다.

---

## 5.3 1억 차원 랜덤 잡음 칩은 배제되는가?

저자의 [Theorem 13](./QualiaAbstractionV3.lean#L217-L221)은 다음과 같다.

\[
W(q,u)\Rightarrow\neg A(u,q)
\]

이 정리는 맞다.

그런데 적용하려면 먼저

\[
W(q,u)
\]

를 알아야 한다.

무관한 잡음 칩 \(u\)가 존재한다고 하자.

물리적 실험에서 잡음 칩을 제거해도 \(q\)가 그대로 보존된다는 사실이 독립적으로 확인되었다면 이 정리는 유용하다.

그러나 현행 형식화에서는 다음과 같이 할 수 있다.

\[
Expr(u,q)=True
\]

\[
Expr(q,u)=False
\]

\[
W(q,u)=False
\]

\[
W(u,q)=True
\]

그러면 제거 공리는 통과한다.

해당 잡음 칩이 실제로 \(q\)에 아무런 영향을 미치지 않는다는 사실은 형식화되지 않았다.

단, \(q=X\)라면 기존 루트 및 외부 공리가 이미 \(A(u,X)\)를 금지한다. 그 배제는 제거 공리의 독립적 성과로 계산할 수 없다.

잡음 칩의 1억이라는 차원 수 역시 현재 언어에는 등장하지 않는다.

차원, 회로 연결, 개입, 출력 변화, 물리적 독립성의 정의가 필요하다.

---

## 5.4 저자 모델 자체의 자기 제거 문제

저자 모델에서 모든 객체는 자기 자신으로 향하는 표현 간선이 없다.

\[
\forall a,\neg Expr(a,a)
\]

따라서

\[
\boxed{\forall a,\ SurvivesWithout(a,a)}
\]

이다.

즉 다음이 전부 참이다.

- 전체계를 제거해도 전체계가 생존한다.
- 논리를 제거해도 논리가 생존한다.
- 부분을 제거해도 그 부분이 생존한다.
- 외부 객체를 제거해도 그 외부 객체가 생존한다.

### Lean 스케치

```lean
namespace QualiaAbstractionV3

theorem totalToy_survives_own_removal
    (a : totalToyModel.Obj) :
    totalToyModel.SurvivesWithout a a := by
  cases a <;> exact fun h => h

end QualiaAbstractionV3
```

물론 실제로는 자기 제거를 정의역에서 제외하려는 의도였을 수 있다.

하지만 현재 정의역은

```lean
Obj → Obj → Prop
```

전체다.

그리고 자기 제거 불가능 공리 하나를 추가해도 근본적인 문제가 해결되지는 않는다.

다음과 같이 다시 자동 확장하면 된다.

\[
W(a,u):=(a\neq u)\land\neg Expr(u,a)
\]

`Abs(u,a)`이면 이미 \(u\neq a\)이므로 모든 비대칭 제거 요구를 만족한다.

따라서 단순한 예외 처리로는 부족하다.

---

## 5.5 실제 제거 테스트에 최소한 필요한 것

독립적인 개입 의미론의 예시는 다음과 같다.

\[
World
\]

\[
remove:World\times Obj\to World
\]

\[
existsAt:World\times Obj\to Prop
\]

\[
W_w(a,u):=existsAt(remove(w,u),a)
\]

여기서 중요한 조건은 다음이다.

- `remove`가 `Expr`의 참거짓을 읽어서 결과를 정하지 않아야 한다.
- 제거 후 객체 동일성을 유지하는 기준이 있어야 한다.
- 삭제된 객체의 소멸이 명시되어야 한다.
- 연결되지 않은 영역의 보존 조건이 필요하다.
- 제거의 연쇄 효과와 동시 제거 의미론이 필요하다.
- 물리적 존재, 계산 기능의 보존, 현상적 존재의 보존을 구분해야 한다.

이 조건을 갖추어야 `abs_implies_removal_dep`가 독립적인 실패 가능성을 갖는다.

---

# 6. 열린 최전선 — `X = Q` vs `X = P_total`

## 판정 — 🔴 Kill-Shot

이 절에서는 저자가 솔직하게 인정한 한계와 저자가 실제로 과대 주장한 부분을 구별해야 한다.

---

## 6.1 `totalToyModel`과 `physicalTotalModel`은 실제로 동형인가?

그렇다.

다음 대응을 사용하면 된다.

| `RestoredObj` | `PhysicalTotalObj` |
|---|---|
| `.totalX` | `.physTotal` |
| `.logicL` | `.logicL` |
| `.part` | `.part` |
| `.ext` | `.ext` |

이 대응 \(f\)는 전단사이며 다음을 보존한다.

\[
f(X_1)=X_2
\]

\[
f(L_1)=L_2
\]

\[
InX_1(a)\iff InX_2(f(a))
\]

\[
Expr_1(a,b)\iff Expr_2(f(a),f(b))
\]

\[
Handle_1(a,b)\iff Handle_2(f(a),f(b))
\]

\[
f(Comp_1(a))=Comp_2(f(a))
\]

\[
f(val_1(a))=val_2(f(a))
\]

제거 술어도 보존한다.

**이 두 구체적인 모델은 실제로 동형이다.**

그러나 [마지막 정리](./QualiaAbstractionV3.lean#L365-L367)는 다음만 증명한다.

```lean
theorem physicalTotal_also_valid :
  IsReal physicalTotalModel .physTotal ∧
  IsQ physicalTotalModel .physTotal
```

이 명제에는 다음이 없다.

- 동형사상
- 전단사 증명
- 관계 보존 증명
- 함수 보존 증명
- 두 모델 사이의 동형성 명제

파일 머리말에 언급된 `isomorphic_total_origin_frontier`라는 이름의 실제 정리도 없다.

따라서 판정은 다음과 같다.

| 주장 | 판정 |
|---|---|
| 두 구체적 모델의 수학적 동형성 | 🟢 Pass |
| 두 구체적 모델의 Lean 동형성 증명 완료 | 미완료 |
| 물리적 총체라는 이름을 붙인 모델도 합격 | 🟢 Pass |
| 실제 물리 우주가 공리를 만족함 | 미증명 |

---

## 6.2 모든 단일 기원 전체계는 동형인가?

**명백히 거짓이다.**

파일 상단 설명에는 임의의 두 단일 기원 전체계가 구조적으로 동형이라는 취지의 문구가 있다.

반례는 매우 간단하다.

### 모델 A

```text
X → L
X → P
L → P
```

### 모델 B

```text
X → L
X → P
```

두 모델 모두 별도의 고립된 외부 객체 `E`를 가진다고 하자.

나머지 함수는 저자의 `totalToyModel`과 동일하게 둔다.

두 모델 모두 `TotalSystem`이다.

그러나

\[
|Expr_A|=3
\]

\[
|Expr_B|=2
\]

이다.

관계를 보존하는 전단사는 참인 순서쌍의 개수를 보존해야 한다.

따라서

\[
\boxed{A\not\cong B}
\]

이다.

객체 수조차 바꿀 필요가 없다.

더 강하게, 두 모델을 실제로 전역 단일 실재로 제한하고 싶다면 두 모델 모두에 \(L\to E\)를 추가하고, `Handle`을 항상 거짓으로 두며 `Comp L`을 `X`로 변경할 수 있다. 두 모델 모두 외부 객체까지 실재성이 제거되지만 여전히 간선 수가 달라 동형이 아니다.

그러므로 일반적인 단일 기원 모델의 범주성 주장까지 성립하지 않는다.

---

## 6.3 더 강한 공격 — 임의의 내부 그래프를 수용할 수 있다

스타 회로보다 훨씬 일반적인 정리를 구성할 수 있다.

임의의 비어 있지 않은 객체 집합 \(P\)와 그 위의 임의의 이항 관계

\[
G\subseteq P\times P
\]

를 선택한다.

\(L\in P\)를 하나 지정하고, 새로운 객체 \(X,E\)를 추가한다.

\[
Obj=\{X\}\sqcup P\sqcup\{E\}
\]

\[
InX=\{X\}\sqcup P
\]

표현 관계를 다음과 같이 정의한다.

\[
Expr=
(\{X\}\times P)\cup G
\]

그 밖의 필드는 다음과 같다.

\[
Comp(a)=
\begin{cases}
X&a=E\\
E&\text{otherwise}
\end{cases}
\]

\[
val=id
\]

\[
Handle=Expr
\]

\[
SurvivesWithout(a,u)=\neg Expr(u,a)
\]

### 증명

- `X`와 `L`은 내부이고 서로 다르다.
- `X`는 모든 \(P\)의 원소를 향한다.
- \(P\)에서 `X`로 향하는 간선은 없다.
- `E`는 고립되어 있다.
- 모든 내부 객체의 `Comp`는 `E`다.
- `E`로 향하는 간선은 없다.
- 제거 의존성은 제5절의 일반 정리로 확보된다.

그러므로

\[
\boxed{
\forall G\subseteq P\times P,\quad
\exists M_G:TotalSystem
}
\]

이다.

여기서 \(G\)에는 다음이 모두 허용된다.

- 빈 관계
- 임의의 유한 DAG
- 완전 그래프
- 자기 루프
- 3-사이클
- 임의 길이 순환
- 랜덤 관계표
- 서로 무관한 부품들의 집합

\(P\)의 크기가 \(n\)이면 이 구성만으로도

\[
2^{n^2}
\]

개의 서로 다른 **라벨이 붙은 내부 관계표**가 존재한다.

동형인 것을 중복 제거한 개수는 이보다 작을 수 있다. 그러나 모델의 다양성이 사라지지는 않는다.

이것이 v0.3의 실질적인 표현력이다.

**임의의 유향 그래프 위에 지배적 루트를 붙이고 외부 원소를 하나 추가하면 유효한 전체계가 만들어진다.**

---

## 6.4 정적 상수 0도 통과할 수 있는가?

그렇다.

심지어 `val=id`까지 필요하지 않다.

제2절의 스타 모델에서 다음과 같이 변경하자.

\[
X=00
\]

\[
val(a)=00\qquad\forall a
\]

즉 모든 입력을 무시하는 상수 함수다.

그런데

\[
val(X)=00=X
\]

이므로 `val_X`가 성립한다.

나머지 공리는 `val`에 추가 제약을 하지 않는다.

따라서 이 변경 모델 역시 `TotalSystem`이다.

\[
\boxed{IsQ(00)\land IsReal(00)}
\]

이다.

### Lean 스케치

```lean
namespace AdversarialV3

open QualiaAbstractionV3

def constantZeroStar : TotalSystem :=
  { completeTwoBitStar with
    val := fun _ => (false, false)
    val_X := rfl }

theorem constant_zero_passes :
    IsQ constantZeroStar (false, false) ∧
    IsReal constantZeroStar (false, false) :=
  ⟨X_isQ constantZeroStar,
   X_isReal constantZeroStar⟩

end AdversarialV3
```

`val X = X`는 고정점 조건이다.

그 조건에서 자기평가, 자기인식, 자기모델링 같은 의미는 자동으로 나오지 않는다.

상수 함수도 자신의 출력값을 고정점으로 가진다.

---

## 6.5 빈 데이터베이스도 통과하는가?

구별이 필요하다.

문자 그대로 `Expr`가 완전히 비어 있는 모델은 다음 공리 때문에 불가능하다.

\[
A(X,L)
\]

하지만 실제 데이터가 하나도 없는 데이터베이스에 루트와 기본 스키마 객체만 존재한다고 구성할 수 있다.

```text
DatabaseRoot → Schema
```

외부 객체를 하나 추가한다.

```text
External
```

- \(X=\text{DatabaseRoot}\)
- \(L=\text{Schema}\)
- \(E=\text{External}\)
- `Handle = Expr`
- `Comp`는 내부 객체를 `External`로 보냄
- `val`은 `DatabaseRoot` 상수 함수

이 3객체 모델도 성립한다.

이는 객체 수 관점에서 최소 모델이기도 하다.

\[
X\neq L
\]

이고

\[
Comp(X)\notin InX
\]

이므로 최소 세 객체가 필요하다.

따라서 `TotalSystem`의 최소 크기는 3이다.

---

## 6.6 무엇이 동형이고 무엇이 단순한 동시 합격인가?

| 비교 대상 | 동형 여부 | 공리 만족 |
|---|---|---|
| 저자의 현상적 toy vs 물리적 toy | 동형 | 둘 다 만족 |
| 저자의 toy vs 순수 2비트 스타 | 비동형 | 둘 다 만족 |
| 3객체 DB 모델 vs 4객체 스타 | 비동형 | 둘 다 만족 |
| 항등 `val` 스타 vs 상수 `val` 스타 | 비동형 | 둘 다 만족 |
| 내부 순환 모델 vs 비순환 모델 | 일반적으로 비동형 | 둘 다 만족 |

여기서 더 정확한 비판은 다음과 같다.

> v0.3은 현상적 해석과 물리적 해석의 동형성 문제를 해결하지 못했다. 동시에 서로 동형조차 아닌 수많은 구조가 동일한 최종 검사를 통과한다.

처음 제기된 두 후보의 구별 문제보다 범위가 더 넓다.

---

## 6.7 열린 최전선은 두 개가 아니다

현재 가능한 후보를 나열하면 다음과 같다.

\[
X=Q
\]

\[
X=P_{\text{total}}
\]

\[
X=\text{2-bit star root}
\]

\[
X=\text{constant zero root}
\]

\[
X=\text{database root}
\]

\[
X=\text{arbitrary graph root}
\]

제시된 각각은 적절한 구조를 부여하면 공리계를 만족할 수 있다.

더구나 현재 Lean 언어에는 아래 의미를 직접 나타내는 독립적인 술어나 타입이 없다.

```lean
PhenomenallyExperienced
PhysicalUniverse
ActuallyConscious
```

`IsQ`는 관계적 검사표다.

따라서

\[
X=Q
\]

의 의미가 `IsQ X`라면 이미 증명되었다.

반면 `X`가 실제 현상적 경험의 전체라는 의미라면, 그 명제와 관계적 검사표 사이를 연결하는 정리가 없다.

---

# 7. 총평 및 v0.4 최소 필요조건

## 7.1 v0.3이 진정으로 개선한 것

다음 성과는 인정한다.

### A. 내부 기원의 존재성과 유일성

\[
\boxed{\exists! r,\ I(r)\land R(r)}
\]

이제 실재가 하나도 없는 모델은 불가능하다.

### B. 외부의 `IsQ` 차단

\[
\boxed{Q(a)\Rightarrow I(a)}
\]

외부 객체를 이용한 복수 `IsReal ∧ IsQ` 공격이 차단된다.

### C. 전역 `IsReal ∧ IsQ` 유일성

\[
\boxed{\exists! a,\ R(a)\land Q(a)}
\]

v0.1 감사에서 요구했던 강한 유일성 명제 중 하나를 충족한다.

### D. 진부분의 전체계 사칭 배제

내부 진부분이 `X`와 같다는 주장에 대해서는 `FalsifierS`가 명확하게 작동한다.

### E. 구체적 모델의 존재

`totalToyModel`은 공리 묶음이 실제로 충족 가능하다는 증인을 제공한다.

정확한 표현은 Lean의 배경 이론을 전제로 한 상대적 무모순성 및 모델 존재 증명이다. Lean 자체의 절대적 무모순성을 증명한 것은 아니다.

---

## 7.2 여전히 뚫려 있는 치명적 구멍

| 우선순위 | 치명적 문제 | 결과 |
|---|---|---|
| 1 | `InX`의 독립적 결정 기준 부재 | 기존 부분 LUT조차 생존 |
| 2 | `X`의 지배적 루트 지위 직접 가정 | 유일성의 설명력 제한 |
| 3 | 단순 조합논리회로의 완전 합격 | 현상적 특이성 확보 실패 |
| 4 | `IsQ`와 `IsReal`의 전역 사분면 복원 | `IsQ`만으로 기원성 식별 불가 |
| 5 | 제거 술어의 자동 확장 | 독립적인 인과 검증 실패 |
| 6 | 임의 내부 그래프 허용 | 추상화의 계층성 미확보 |
| 7 | `val`의 고정점 조건 | 상수 함수 합격 |
| 8 | 현상적 의미를 연결하는 독립적 근거 부재 | 실제 감각질에 대한 결론 불가 |

특히 중요하게 지적한다.

`InX : Obj → Prop`는 집합을 지정하는 필드이고 `X : Obj`는 해당 집합의 원소 하나다.

현재 공리계에는 `X`라는 객체가 실제로 모든 내부 객체의 합성물이라는 부분전체론적 보장이 없다.

`X`와 `InX`의 관계는 소속과 방향적 간선으로 규정된다.

전체의 물리적 구성, 정보적 구성, 부분들의 결합, 최대성은 별도 문제로 남아 있다.

---

## 7.3 v0.4에서 먼저 추가해야 할 감사 정리

새로운 공리를 추가하기 전에 현행 체계가 허용하는 부정적 결과를 공식적으로 고정할 것을 요구한다.

```lean
-- 긍정 결과
isQ_implies_inX
external_not_isQ
real_and_isQ_iff_X
unique_real_and_isQ
falsifierS_refutes_eq_X

-- 부정 결과
partial_lut_admits_total_expansion
complete_two_bit_star_valid
constant_zero_star_valid
totalToy_ext_isReal
proper_part_can_be_isQ
independence_2x2_v3
internal_cycle3_possible
arbitrary_expr_admits_removal
arbitrary_internal_graph_embeddable
nonisomorphic_total_systems_exist
```

이것들을 CI에 넣으면 이후 버전에서 어느 문제가 실제로 해결되었는지를 추적할 수 있다.

---

## 7.4 v0.4 최소조건 ① — 전체계의 경계를 독립적으로 결정하라

현재 방식에서는 반례가 발생했을 때 불리한 객체를 외부로 보내는 것이 가능하다.

예를 들면

\[
10\notin InX
\]

로 지정하면 기존 부분 조회표가 살아난다.

따라서 최소한 다음 질문에 대한 독립적인 답이 필요하다.

- 어떤 객체가 전체계의 부분인가?
- 시스템 전체는 어떻게 구성되는가?
- 물리적으로 동일한 회로의 사용되지 않는 비트는 내부인가?
- `Expr` 관계가 바뀌어도 영역 선택은 유지되는가?
- 서로 경쟁하는 영역 선택 가운데 무엇이 정당한가?

가능하다면 `InX`를 자유롭게 지정하는 대신 독립적으로 정의한 부분 관계에서 도출해야 한다.

\[
InX(a)\iff PartOf(a,X)
\]

물론 `PartOf`에도 독립적인 의미론이 필요하다. 이름만 바꾸면 같은 문제가 반복된다.

---

## 7.5 v0.4 최소조건 ② — 지배적 루트를 왜 요구하는지 설명하라

다음 공리를 재검토해야 한다.

```lean
total_abstracts_parts
```

모든 부분이 전체로부터 직접 추상화되어야 하는 이유가 무엇인가?

다음과 같은 약한 구조와의 차이를 검증해야 한다.

- 직접 추상화
- 유한 단계 도달 가능성
- 생성 가능성
- 부분전체 관계
- 인과적 의존성
- 정보 복원 가능성

이들이 동일하다는 근거는 현재 없다.

공리를 유지하는 것 자체는 정당한 선택이다. 다만 그 경우 내부 기원 유일성을 스타 구조의 수학적 귀결로 명시해야 한다.

---

## 7.6 v0.4 최소조건 ③ — 제거 연산을 독립시켜라

다음 형태의 자동 정의를 허용하는 동안 제거 검사는 기존 구조를 배제하지 못한다.

```lean
SurvivesWithout := fun a u => ¬ Expr u a
```

최소 검증 기준은 다음과 같다.

| 실험 | 요구되는 결과 |
|---|---|
| 무관한 잡음 칩 제거 | 대상 보존 |
| 필수 부품 제거 | 관련 기능 소실 |
| 대상 자체 제거 | 대상 소실 또는 정의역 제외 |
| 중복 부품 하나 제거 | 중복성에 맞는 결과 |
| 두 부품 동시 제거 | 결합 의존성 반영 |

`Expr` 판정 이전에 제거 결과를 고정하고, 두 관계가 실제로 일치하는지를 검사해야 한다.

---

## 7.7 v0.4 최소조건 ④ — 상수 함수와 단순 조회표를 어떻게 취급할지 결정하라

다음 세 진술을 구분해야 한다.

1. 2비트 스타 회로가 관계적 검사표를 만족한다.
2. 2비트 스타 회로가 실제 현상적 전체계다.
3. 모든 관계적 전체계는 실제로 현상적이다.

현재 공리계는 1을 허용한다.

2와 3을 주장하려면 추가적인 철학적 또는 경험적 근거가 필요하다.

반대로 2비트 스타 회로도 현상적 전체일 수 있다는 입장을 취할 수는 있다. 그 경우 이론의 적용 범위가 넓어지는 만큼, 회로 반례를 제거했다고 주장해서는 안 된다.

---

## 7.8 v0.4 최소조건 ⑤ — 의미론적 연결을 독립적으로 검증하라

현재까지 확보된 가장 강한 명제는 다음과 같다.

\[
\exists!a,\ IsReal(a)\land IsQ(a)
\]

그러나 궁극적인 목표가 현상적 실재라면 필요한 연결은 다음과 같다.

\[
IsReal(a)\land IsQ(a)
\Rightarrow Phenomenal(a)
\]

단순히 이 명제를 새로운 공리로 추가하면 v0.1 정리 7의 문제가 재발한다.

따라서 독립적인 정당화가 필요하다.

이 부분은 Lean 정리의 개수를 늘리는 것만으로 해결되지 않는다.

---

# 최종 심사 의견

v0.3은 v0.1보다 강한 수학적 이론이다.

이제 지정된 전체계가 내부의 유일한 실재이며, 전역적으로도 `IsReal ∧ IsQ`를 만족하는 객체가 정확히 하나임을 증명할 수 있다.

하지만 그 유일한 객체가 무엇을 의미하는지는 여전히 결정되지 않았다.

가장 결정적인 반례는 다음 부울식 하나다.

\[
\boxed{
Expr(a,z)=
\neg a_1\land\neg a_0\land(z_1\oplus z_0)
}
\]

이 관계에 적절한 보완 함수와 영역, 제거 술어를 부여하면

- 전체계 공리 전부 통과
- `IsReal` 통과
- `IsQ` 통과
- `IsCompleteInX` 통과
- `FalsifierS` 부재
- 내부 실재 유일성 통과
- 전역 `IsReal ∧ IsQ` 유일성 통과

가 동시에 성립한다.

심지어 `val`을 상수 0으로 바꾸어도 살아남는다.

---

**최종 판결**

| 평가 대상 | 판결 |
|---|---|
| Lean 형식화 프로젝트 | 🟢 Pass |
| 지정된 전체계의 관계적 기원 이론 | 🟢 Pass |
| 내부 실재 유일성 정리 | 🟢 Pass |
| 독립적인 제거 의존성 이론 | 🔴 Kill-Shot |
| 비현상적 구조 배제 이론 | 🔴 Kill-Shot |
| 현상적 실재의 필연성 증명 | 🔴 Kill-Shot |
| 현상적 전체와 물리적 전체만 남았다는 주장 | 🔴 Kill-Shot |

**외부 심판으로서 v0.4에 요구하는 것은 명확하다.**

> 2비트 스타 회로가 왜 현상적 전체가 될 수 없는지, 그 회로를 미리 진부분으로 지정하지 않고, 현상성이 없다고 미리 가정하지 않고, 제거 결과를 표현 관계에서 역산하지 않고 설명하라.

그 요구를 견디기 전까지 v0.3은 **지배적 루트를 가진 관계 구조의 형식 이론**으로 인정한다.

**감각질의 존재론적 식별 이론으로서는 채택을 거부한다.**