# 부록. 이 책의 조사 범위, 한계, 참고 문헌

이 책은 검증한 사실과 확인하지 못한 범위를 숨기지 않는다. 독자가 본문의 숫자와 구조를 신뢰하고 스스로 다시 확인할 수 있도록 확인 수준별 범위와 전체 출처를 남긴다.

## 자료별 확인 수준과 한계

이 책에서 다룬 논문 4편과 코드 예시는 자료 접근 범위에 따라 확인 수준이 다르다.

| 대상 자료 | 확인 수준 | 본문에 담은 범위와 제외 항목 |
| --- | --- | --- |
| `rustc` 건전성 실증 연구 `arXiv:2608.28713v1` | 논문 전문 확인 | 30건 수집 절차, 5번~8번 표의 모든 수치, 6절 오라클 평가와 문서 공백을 원문에서 확인했다 |
| PROCTOR 프레임워크 *IEEE S&P* 2026 | 공개 저장소 코드 및 보도 확인 | `Yale-PROCTOR/proctor`, `crat`, `proctor-sp-dockerfile` 코드에서 확인한 12개 크레이트와 16개 패스 구조만 적었다. 유료 PDF와 Zenodo 내부 파일은 열람하지 못해 벤치마크 수치는 제외했다 |
| 출력 매개변수 변환 *ACM TOSEM* 2026 | 공개 저장소 코드 및 출판 목록 확인 | `kaist-plrg/nopcrat`과 `outparam_replacer` 코드, PLDI 2024 이후 풀 리퀘스트에서 확인한 분석 기법만 적었다. 유료 PDF 내부 수치는 제외했다 |
| 타입 펀닝 공용체 보안 *IEEE S&P* 2026 | 공개 저장소 코드 및 출판 목록 확인 | `union_replacer/src/punning` 코드에서 확인한 Andersen 분석, 역방향 CFG, `bytemuck` 분류와 생성 구조체만 적었다. 유료 PDF 내부 수치는 제외했다 |
| 본문의 C와 Swift 비교 코드 | 개념 설명용 가상 예시 | 논문 원문 발췌가 아니며, 독자 이해를 돕기 위해 작성한 개념 비교 예시다 |
| Swift 컴파일러와의 비교 | 구조적 유추 | `rustc`에서 집계된 건전성 버그 수치를 Swift 컴파일러 결함률로 대입할 수 없다 |

## 참고 문헌

1. 2026년 11월 30일 헬로디디 기사 [기능은 그대로, 안전성은 높인다, KAIST 소프트웨어 변환 기술 개발](https://www.hellodd.com/news/articleView.html?idxno=114057)을 참고했다.
2. *Communications of the ACM* 2025년 11월 표지 논문 [Automatically Translating C to Rust](https://doi.org/10.1145/3737696)을 참고했다.
3. PROCTOR 프레임워크 자료로 [*IEEE Security & Privacy* 2026 논문](https://doi.org/10.1109/MSEC.2026.3709880)과 [Yale-PROCTOR/proctor](https://github.com/Yale-PROCTOR/proctor), [Yale-PROCTOR/crat](https://github.com/Yale-PROCTOR/crat), [proctor-sp-dockerfile](https://github.com/Yale-PROCTOR/proctor-sp-dockerfile) 저장소를 확인했다.
4. 출력 매개변수 변환 자료로 [*ACM TOSEM* 2026 논문](https://doi.org/10.1145/3860636), [PLDI 2024 논문](https://doi.org/10.1145/3656406), [kaist-plrg/nopcrat](https://github.com/kaist-plrg/nopcrat) 저장소를 확인했다.
5. 타입 펀닝 공용체와 태그 있는 공용체 자료로 [*IEEE Security & Privacy* 2026 논문](https://doi.org/10.1109/MSEC.2026.3710213)과 [*ASE* 2024 Urcrat 논문](https://doi.org/10.1145/3691620.3694985)을 확인했다.
6. `rustc` 건전성 실증 연구 자료로 [*PACMSE* ISSTA 2026 논문](https://doi.org/10.1145/3832220), [arXiv:2608.28713 전문](https://arxiv.org/abs/2608.28713), [프로젝트 페이지](https://yusungsim.github.io/issta26/)를 확인했다.
