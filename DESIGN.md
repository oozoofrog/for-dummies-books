# C to Rust For Dummies — Design Environment

## Chosen Direction: 클래식 Wiley 인쇄판 (`wiley-classic-print`)
- **Tagline**: 명조 본문 + 초굵은 고딕 제목 + 원형 흑백·노랑 라인아트 아이콘의 정통 종이책 For Dummies
- **Reference Metaphor**: 서점에서 펼치는 정통 Wiley For Dummies 종이책 원서
- **Rationale**: 실제 Wiley For Dummies 원서처럼 명조 본문으로 긴 글의 가독성을 챙기고, 두꺼운 검정 규칙선·원형 4종 아이콘·회색 사이드바·검정 사각 Part of Tens 번호로 종이책 특유의 권위와 친근함을 살립니다.

## Plain-Language Dial Summary
- **Density**: 46/100
- **Warmth**: 64/100
- **Border Clarity**: 82/100
- **Roundness**: 8/100
- **Motion**: 10/100

## Explicitly Rejected Patterns
- `purple-gradients`
- `nested-cards`
- `decorative-badges`
- `heavy-drop-shadows`
- `fixed-font-sizes`
- `excessive-3d-neon-bloom`
- `decorative-step-numbers`
- `cream-terracotta-cliche`

## Generated Platform Artifacts
- Web CSS: `.design-env/generated/web/tokens.css`
- Tailwind v4 `@theme`: `.design-env/generated/web/tailwind-theme.css`

## Locked Design Tokens

<!-- design-workbench:tokens:start -->
> Single Source of Truth synced from `.design-env/tokens.json`.

### Semantic Color Tokens

| Token | Light | Dark | High-Contrast Light | High-Contrast Dark |
| --- | --- | --- | --- | --- |
| `color.canvas` | `#EAE6DC` | `#0E0E0D` | `#FFFFFF` | `#050608` |
| `color.surface` | `#FCFAF4` | `#181715` | `#F5F6F8` | `#0E1014` |
| `color.surfaceElevated` | `#FFFFFF` | `#23211D` | `#FFFFFF` | `#181C22` |
| `color.textPrimary` | `#161616` | `#EEECE4` | `#0A0A0B` | `#FFFFFF` |
| `color.textSecondary` | `#4E4B45` | `#A9A497` | `#272A30` | `#E2E6EC` |
| `color.border` | `#605F5D` | `#A39E8F` | `#4A4F59` | `#8E96A4` |
| `color.borderStrong` | `#161616` | `#E6E1CF` | `#0A0A0B` | `#FFFFFF` |
| `color.accent` | `#FFD200` | `#F2C800` | `#C2A000` | `#F5D53D` |
| `color.accentForeground` | `#141414` | `#141414` | `#FFFFFF` | `#050608` |
| `color.danger` | `#A6261E` | `#F06A61` | `#991B1B` | `#FF6B6B` |
| `color.success` | `#1F6E4A` | `#4ADE80` | `#14532D` | `#4ADE80` |
| `color.warning` | `#9A6700` | `#FACC15` | `#854D0E` | `#FACC15` |

### Typography, Spacing, Radius & Motion

| Category | Token | Value |
| --- | --- | --- |
| Typography | `displayFont` | `'Helvetica Neue', 'Apple SD Gothic Neo', 'Noto Sans KR', sans-serif` |
| Typography | `bodyFont` | `'AppleMyungjo', 'Noto Serif KR', Georgia, serif` |
| Typography | `monoFont` | `'SF Mono', Menlo, Consolas, monospace` |
| Typography | `appleDesign` | `serif` |
| Typography | `size.body / title / display` | `16px / 25px / 31px` |
| Spacing | `xs / sm / md / lg / xl / panelPadding` | `4px / 8px / 15px / 21px / 29px / 19px` |
| Radius | `sm / md / lg / pill` | `1px / 1px / 2px / 999px` |
| Border | `width / strongWidth / focusRingWidth` | `1.5px / 2px / 2px` |
| Motion | `durationFast / Base / Slow` | `79ms / 136ms / 224ms` |
| Motion | `easing / spring` | `cubic-bezier(0.2, 0, 0, 1)` (response `0.21`, damping `0.93`) |
| Motion | `reducedMotionPolicy` | `respect-system-instant-fade` |
<!-- design-workbench:tokens:end -->

## Verification Commands
- Drift check: `design-workbench sync-check --project .`
- Deterministic lint: `design-workbench lint --project .`
