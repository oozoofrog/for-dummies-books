#!/usr/bin/env python3
"""Deterministic unslop, Korean tech-writing, and EPUB3 structure checker."""

import html
import re
import sys
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path

FORBIDDEN_PATTERNS = {
    "em_or_en_dash": re.compile(r"[—–]"),
    "arrow_symbol": re.compile(r"→|->"),
    "middle_dot_shorthand": re.compile(r"·"),
    "parenthetical": re.compile(r"\([^()\n]+\)"),
    "bold_in_body": re.compile(r"<(?:\w+:)?strong\b[^>]*>.*?</(?:\w+:)?strong>", re.S),
    "forced_threes_ko": re.compile(r"세 가지|네 가지|다섯 가지"),
    "translationese_ko": re.compile(
        r"에 대해 알아보|를 통해|되어진|할 수 있게 되었|매우 |굉장히 |상당히 |획기적|압도적|혁신적|진행한다|수행한다|처리한다"
    ),
    "ai_english_words": re.compile(
        r"\b(additionally|crucial|delve|enhance|foster|landscape|pivotal|showcase|testament|underscore|vibrant|leverage|utilize|harness|substrate|paradigm)\b",
        re.I,
    ),
    "raw_url_in_prose": re.compile(r"https?://"),
    "colon_in_prose": re.compile(r"(?<!https)(?<!http):(?=\s|$)"),
    "register_mix_polite": re.compile(r"(?:합니다|입니다|하세요|십시오|습니다)(?=[.!?\s]|$)"),
    "swift_ios_leak": re.compile(
        r"\b(?:Swift|iOS|Objective-C|NSError|withUnsafeBytes|UnsafeMutablePointer|associatedtype|any Protocol|some Protocol)\b",
        re.I,
    ),
}

KEY_NUMBERS = [
    "969", "320", "27", "23", "30", "11", "17", "18", "15", "14",
    "1,291", "1,079", "3,552", "866", "855", "2,813", "324", "345",
    "19", "16", "12", "1.93.0", "0.104.0", "ab4f18e",
]


def extract_body_prose(raw_xml: str) -> tuple[list[str], str, list[str]]:
    root = ET.fromstring(raw_xml)
    body = None
    for elem in root.iter():
        if elem.tag.endswith("}body") or elem.tag == "body":
            body = elem
            break
    if body is None:
        return [], "", []

    body_xml = ET.tostring(body, encoding="unicode")
    raw_no_pre = re.sub(r"<(?:\w+:)?pre\b.*?</(?:\w+:)?pre>", "", body_xml, flags=re.S)
    raw_no_code = re.sub(r"<(?:\w+:)?code\b.*?</(?:\w+:)?code>", "", raw_no_pre, flags=re.S)

    bold_matches = FORBIDDEN_PATTERNS["bold_in_body"].findall(raw_no_code)
    p_blocks = re.findall(r"<(?:\w+:)?p\b[^>]*>(.*?)</(?:\w+:)?p>", raw_no_code, flags=re.S)
    paragraphs = [
        re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", " ", p))).strip()
        for p in p_blocks
    ]

    text_no_tags = html.unescape(re.sub(r"<[^>]+>", " ", raw_no_code))
    text_no_tags = re.sub(r"\s+", " ", text_no_tags).strip()
    return bold_matches, text_no_tags, paragraphs


def audit_epub(epub_path: Path) -> int:
    counts = {k: 0 for k in FORBIDDEN_PATTERNS}
    samples: dict[str, list[str]] = {k: [] for k in FORBIDDEN_PATTERNS}
    chapters = []
    long_sentences: list[str] = []
    full_text_parts: list[str] = []
    svg_files: list[str] = []
    cover_files: list[str] = []

    with zipfile.ZipFile(epub_path) as z:
        assert z.read("mimetype").decode() == "application/epub+zip", "Invalid mimetype"
        names = sorted(z.namelist())
        svg_files = [n for n in names if n.endswith(".svg")]
        cover_files = [n for n in names if "cover" in n.lower()]
        for name in names:
            if name.endswith(".xhtml") and name.startswith("EPUB/text/") and not name.endswith("title_page.xhtml") and not name.endswith("cover.xhtml"):
                chapters.append(name)
                raw = z.read(name).decode("utf-8")
                # Validate well-formed XHTML
                ET.fromstring(raw)
                bolds, prose, paragraphs = extract_body_prose(raw)
                full_text_parts.append(prose)
                counts["bold_in_body"] += len(bolds)
                for b in bolds[:5]:
                    samples["bold_in_body"].append(f"{name}: {re.sub(r'<[^>]+>', '', b)}")
                for key, pat in FORBIDDEN_PATTERNS.items():
                    if key == "bold_in_body":
                        continue
                    matches = pat.findall(prose)
                    counts[key] += len(matches)
                    for m in matches[:5]:
                        samples[key].append(f"{name}: {m}")
                for p in paragraphs:
                    for sent in re.split(r"(?<=[.!?])\s+", p):
                        if len(sent) > 130:
                            long_sentences.append(f"{name} ({len(sent)}c): {sent[:95]}...")

    full_text = " ".join(full_text_parts)
    # Also include inline code text for numbers like 1.93.0, 0.104.0, ab4f18e
    with zipfile.ZipFile(epub_path) as z:
        raw_all = " ".join(
            z.read(name).decode("utf-8")
            for name in chapters
        )
        svg_all = " ".join(
            z.read(name).decode("utf-8")
            for name in svg_files
        )
    svg_swift_hits = FORBIDDEN_PATTERNS["swift_ios_leak"].findall(svg_all)
    if svg_swift_hits:
        counts["swift_ios_leak"] += len(svg_swift_hits)
        samples["swift_ios_leak"].extend(f"SVG: {m}" for m in svg_swift_hits[:5])
    missing_nums = [num for num in KEY_NUMBERS if num not in raw_all]

    char_count_with_spaces = len(full_text)
    char_count_no_spaces = len(re.sub(r"\s+", "", full_text))

    print(f"EPUB: {epub_path}")
    print(f"Chapters checked: {len(chapters)}")
    print(f"Embedded SVGs: {len(svg_files)} ({', '.join(svg_files)})")
    print(f"Cover entries: {', '.join(cover_files)}")
    print(f"Body prose chars (excl. code): {char_count_with_spaces:,} with spaces / {char_count_no_spaces:,} no spaces")
    total = 0
    for key, val in counts.items():
        total += val
        ex = f" | samples: {samples[key][:4]}" if samples[key] else ""
        print(f"  {key}: {val}{ex}")
    print(f"  long_sentences(>130c): {len(long_sentences)}")
    for ls in long_sentences[:10]:
        print(f"    {ls}")
    print(f"  missing_key_numbers: {len(missing_nums)} {missing_nums}")
    print(f"TOTAL_SLOP_HITS: {total}")
    return total + len(long_sentences) + len(missing_nums)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: check_book.py <path.epub>", file=sys.stderr)
        sys.exit(2)
    issues = audit_epub(Path(sys.argv[1]))
    sys.exit(0 if issues == 0 else 1)
