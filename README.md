# For Dummies Books

복잡한 기술 논문과 시스템 주제를 초보자도 단번에 이해할 수 있도록 For Dummies 형식으로 풀어낸 한국어 EPUB3 책 시리즈 저장소다.

## 출간 목록

| 책 제목 | 판본 | 다운로드 | 원고 경로 |
| --- | --- | --- | --- |
| C to Rust For Dummies | `c-to-rust-v1.0.0` | [EPUB3 내려받기](https://github.com/oozoofrog/for-dummies-books/releases/download/c-to-rust-v1.0.0/c-to-rust-for-dummies.epub) | [books/c-to-rust-for-dummies](books/c-to-rust-for-dummies) |

## 로컬 빌드

각 책 디렉터리에서 `build.sh`를 실행하면 `pandoc`으로 EPUB3를 빌드한다.

```bash
cd books/c-to-rust-for-dummies
./build.sh
python3 scripts/check_book.py dist/c-to-rust-for-dummies.epub
```
