# C to Rust For Dummies

C 코드를 Rust로 옮길 때 문법 직역만으로 해결되지 않는 정적 분석 타입 복원 문제와 `unsafe` 없는 Rust에서 발견된 `rustc` 건전성 버그 30건 실증 연구를 For Dummies 형식으로 재구성한 EPUB3 원고 저장소다.

## 디렉터리 구조

- `book.yaml` EPUB3 메타데이터
- `chapters/` 서문, 제1부~제4부(8장), 부록 마크다운 원고
- `assets/` For Dummies 표지(`cover.svg`, `cover.png`)와 본문용 SVG 도표 4종
- `styles/book.css` 라이트와 다크 리더기 호환 For Dummies 스타일시트
- `build.sh` `pandoc` 기반 EPUB3 빌드 스크립트(`dist/c-to-rust-for-dummies.epub` 출력)
- `scripts/check_book.py` unslop, 한국어 문체, XHTML 정합성, 핵심 수치 누락 검증 스크립트

## 빌드와 검증

```bash
./build.sh
python3 scripts/check_book.py dist/c-to-rust-for-dummies.epub
```

`~/Downloads` 폴더로 결과물을 함께 복사하려면 `--copy-downloads` 옵션을 붙인다.

```bash
./build.sh --copy-downloads
```
