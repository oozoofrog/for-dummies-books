# C to Rust For Dummies — Product Specification

> Compiled by `design-workbench` on 2026-12-07T08:37:12.623Z.

## 30-Second Value Proposition
C 코드를 Rust로 옮길 때 정적 분석 타입 복원(PROCTOR 16패스)과 rustc 건전성 버그 30건을 For Dummies 시리즈 정통 조판으로 풀어낸 한국어 EPUB3 안내서

## Target Audience & Platforms
- **Audience**: C·Rust 시스템 개발자 및 정적 분석·컴파일러 안전성 입문자
- **Platforms**: web
- **Slug**: `c-to-rust-for-dummies`

## Everyday Feel References
- 서점에서 펼치는 정통 Wiley For Dummies 종이책의 노랑·검정 부/장 오프너, 원형 4종 아이콘 콜아웃, 회색 사이드바, Part of Tens 대형 번호 배지
- Apple Books·macOS·iOS EPUB3 리더기에서 라이트 모드와 다크 모드를 오가도 대비가 무너지지 않는 조판
- 긴 한국어 제목과 영문 Rust 식별자(#[repr(C, align(...))], analyze_reaching_writes)가 표와 코드 블록에서 깨지지 않는 레이아웃

## Non-Negotiable Product Constraints
- EPUB3 XHTML + CSS에서 JavaScript 없이 정적 렌더링으로 100% 동일하게 구현될 것
- 본문 unslop 규칙(굵은 강조 남용 금지, 장식 이모지 금지, 한 문장 130자 이하)과 충돌하지 않을 것
- 라이트·다크 리더기 양쪽에서 노랑(#FFD200)과 먹색(#141414) 대비가 선명할 것

## Real Domain Copy & Stress Cases
- **Primary Action**: EPUB3 조판 컴파일
- **Secondary Action**: 시안 3종 비교
- **Navigation**: 서문 · 안내 상자 · 제1부 · PROCTOR 16패스 · 제2부 · 출력 매개변수와 공용체 · 제3부 · rustc 결함 30건 · 제4부 · 10가지 핵심 수칙
- **Long String Stress Test**: `#[repr(C, align(8))] struct PunningBuffer { raw: [u8; 64] } — analyze_reaching_writes / arXiv:2608.28713v1`
- **Empty State**: 아직 선택된 For Dummies 내면 조판이 없습니다 — 상단 Draft Prototype 탭에서 클래식 인쇄판, 모던 e-리더판, 고밀도 핸드북판 3종을 비교하고 다이얼을 조정해 주세요.
- **Error State**: 다크 모드 노랑 대비 경고 — 어두운 배경 위에 짙은 노랑 글자나 검정 선이 겹치면 가독성이 떨어집니다. 다크 모드 전용 노랑(#F5C800)과 어두운 잉크(#141414) 배지 조합을 유지하세요.
