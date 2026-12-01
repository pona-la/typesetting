"""Convert Wasona MDX to Typst, or preview differences against hand-edited pages.

Examples:
  python3 wasona/mdx-convert.py --section more
  python3 wasona/mdx-convert.py --section basics-1 --output /tmp/wasona-preview
"""

import argparse
import html
import json
import re
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DEFAULT_SOURCE = ROOT.parents[1] / "_astro/wasona.com/content/en"
SIMPLE_TAG = re.compile(
    r"<(Word|Sentence|Row|Message)\b(?:[^\"'<>]|\"[^\"]*\"|'[^']*')*/>", re.S
)
INLINE = re.compile(
    r"<Link\s+[^>]+?\s*/>|<Audio\s+[^>]+?\s*/>|<br\s*/>|"
    r"<a\s+[^>]+?>.*?</a>|</?(?:b|i|u|strong)>|"
    r"\[[^\]]+\]\([^\n]+?\)|\[\^\w+\]|"
    r"\*\*\*.+?\*\*\*|\*\*.+?\*\*|"
    r"(?<!\*)\*(?!\s).+?(?<!\s)\*(?!\*)|"
    r"(?<!\w)_(?!\s).+?(?<!\s)_(?!\w)",
    re.S,
)


def quote(value):
    return json.dumps(html.unescape(value), ensure_ascii=False)


def escape(value):
    value = html.unescape(value).replace("--", "—")
    return re.sub(r"([\\#\$@\[\]\*_~])", r"\\\1", value)


def attrs(tag):
    return {
        key: html.unescape(value)
        for key, _, value in re.findall(
            r'(\w+)\s*=\s*(["\'])(.*?)\2', tag, re.S
        )
    }


def inline(value, page="", footnotes=None, titles=None):
    result, pos = [], 0
    for match in INLINE.finditer(value):
        result.append(escape(value[pos : match.start()]))
        token = match.group()
        if token.startswith("<Link"):
            data = attrs(token)
            url = data["url"]
            target = (
                "https://wasona.com/en/" + url + ("" if "#" in url else "/")
            )
            label = data.get("text", (titles or {}).get(url.split("#")[0], url))
            result.append(
                f"#link({quote(target)})[{inline(label, page, footnotes, titles)}]"
            )
        elif token.startswith("<Audio"):
            data = attrs(token)
            result.append(escape(data.get("text", data["file"])))
        elif token.startswith("<br"):
            result.append("#linebreak() ")
        elif token.startswith("<a "):
            data = attrs(token)
            label = re.sub(r"^<a[^>]*>|</a>$", "", token)
            result.append(
                f'#link({quote(data["href"])})[{inline(label, page, footnotes, titles)}]'
            )
        elif token.startswith("<"):
            result.append(
                {
                    "<b>": "#strong[",
                    "</b>": "]",
                    "<strong>": "#strong[",
                    "</strong>": "]",
                    "<i>": "#emph[",
                    "</i>": "]",
                    "<u>": "#underline[",
                    "</u>": "]",
                }[token]
            )
        elif token.startswith("[") and "](" in token:
            label, target = token[1:].split("](", 1)
            target = target[:-1]
            if target.startswith("#"):
                anchor = "texture-words" if target == "#kiki" else target[1:]
                result.append(
                    f"#link(<{page}-{anchor}>)[{inline(label, page, footnotes, titles)}]"
                )
            else:
                result.append(
                    f"#link({quote(target)})[{inline(label, page, footnotes, titles)}]"
                )
        elif token.startswith("[^"):
            note = (footnotes or {}).get(token[2:-1])
            result.append(
                f"#footnote[{inline(note, page, titles=titles)}]"
                if note
                else escape(token)
            )
        else:
            size = (
                3
                if token.startswith("***")
                else 2 if token.startswith("**") else 1
            )
            start = (
                "#strong[#emph["
                if size == 3
                else "#strong[" if size == 2 else "#emph["
            )
            result.append(
                start
                + inline(token[size:-size], page, footnotes, titles)
                + ("]]" if size == 3 else "]")
            )
        pos = match.end()
    result.append(escape(value[pos:]))
    return "".join(result)


def slug(value):
    return re.sub(r"[^a-z0-9]+", "-", value.lower()).strip("-")


def example(tag, page, titles):
    data = attrs(tag)
    kind = re.match(r"<([A-Za-z]+)", tag).group(1)
    if kind in ("Row", "Message"):
        return None
    raw_sl = data["sl"]
    sl = re.sub(r"</?(?:b|i|u|strong)>", "", raw_sl)
    args = [quote(sl)]
    if "m" in data:
        args.append("m: [" + inline(data["m"], page, titles=titles) + "]")
    if "sp" in data:
        glyphs = data["sp"]
        args.append(
            "sp: [" + inline(glyphs, page, titles=titles) + "]"
            if "<" in glyphs
            else "sp: " + quote(glyphs)
        )
    if raw_sl != sl:
        args.append("shown: [" + inline(raw_sl, page, titles=titles) + "]")
    return "  " + kind.lower() + "(" + ", ".join(args) + "),"


def prepare(source):
    source = re.sub(r"\{/\*.*?\*/\}", "", source, flags=re.S)
    source = re.sub(r"^import .+\n", "", source, flags=re.M)
    source = re.sub(r"\n{3,}", "\n\n", source)
    return SIMPLE_TAG.sub(
        lambda match: re.sub(r"\s+", " ", match.group()), source
    )


def convert(path, source, titles, preview=False):
    _, frontmatter, body = prepare(source).split("---", 2)
    title = re.search(r'^title:\s*["\'](.*)["\']$', frontmatter, re.M).group(1)
    page = path.stem
    practice = bool(re.search(r"<Practice\b", body))
    footnotes = dict(re.findall(r"^\[\^(\w+)\]:\s*(.+)$", body, re.M))
    body = re.sub(r"^\[\^\w+\]:\s*.+\n?", "", body, flags=re.M)
    out = [
        '#import "../../template.typ": *',
        "",
        "#show: template",
        "",
        "= " + escape(title),
        "",
    ]
    unsupported = Counter()
    in_list = False
    numbered_block = False
    in_numbered_run = False
    for line in body.strip().splitlines():
        stripped = line.strip()
        numbered = re.match(r"^(\d+)\.\s+(.+)$", line)
        if numbered_block and not numbered:
            out.append("]")
            numbered_block = False
        if not numbered:
            in_numbered_run = False
        if stripped == "<List>":
            in_list = True
            out.append("#list((")
        elif stripped == "</List>":
            in_list = False
            out.append("))")
        elif in_list and stripped.startswith(("<Word", "<Sentence")):
            out.append(example(stripped, page, titles))
        elif not stripped:
            if not in_list:
                out.append("")
        elif stripped.startswith("<Practice "):
            out.append(f'#exercises("{page[:2]}")')
        elif stripped in ("<hr />", "***"):
            out.append("#hrule()")
        elif stripped.startswith("<") and not stripped.startswith(
            ("<img ", "<br ")
        ):
            name = re.match(r"</?([A-Za-z]+)", stripped)
            if name:
                unsupported[name.group(1)] += 1
                if preview:
                    out.append(
                        "// UNSUPPORTED MDX: " + stripped.replace("*/", "* /")
                    )
            else:
                out.append(inline(line, page, footnotes, titles))
        elif match := re.match(r"^(#{2,3})\s+(.+)$", line):
            out.append(
                "=" * len(match.group(1))
                + " "
                + inline(match.group(2), page, footnotes, titles)
                + f" <{page}-{slug(match.group(2))}>"
            )
        elif "<img " in line:
            before, rest = line.split("<img ", 1)
            src = attrs("<img " + rest)["src"]
            before = before.replace("<br />", "")
            bullet = re.match(r"^\s*[-*]\s", before)
            if bullet:
                out.append(
                    "- "
                    + inline(before[bullet.end() :], page, footnotes, titles)
                )
                out.append(
                    f'  #image("../../images/more/{Path(src).name}", width: 100%)'
                )
            else:
                if before:
                    out.append(inline(before, page, footnotes, titles))
                out.append(
                    f'#image("../../images/more/{Path(src).name}", width: 100%)'
                )
        elif match := re.match(r"^(\s*)[-*]\s+(.+)$", line):
            out.append(
                "  " * (len(match.group(1)) // 2)
                + "- "
                + inline(match.group(2), page, footnotes, titles)
            )
        elif numbered:
            if not in_numbered_run:
                if int(numbered.group(1)) != 1:
                    out.extend(
                        [
                            "#block[",
                            f'  #set enum(numbering: "1.", start: {numbered.group(1)})',
                        ]
                    )
                    numbered_block = True
                in_numbered_run = True
            out.append(
                "+ " + inline(numbered.group(2), page, footnotes, titles)
            )
        else:
            hard_break = line.endswith("  ")
            out.append(
                inline(line.rstrip(), page, footnotes, titles)
                + ("\\" if hard_break else "")
            )
    if numbered_block:
        out.append("]")
    return "\n".join(out).rstrip() + "\n", unsupported, practice


def make_titles(source_root):
    titles = {}
    for path in source_root.glob("*/*.mdx"):
        source = path.read_text()
        frontmatter = source.split("---", 2)[1]
        ident = re.search(r'^slug:\s*"en/(.*?)"$', frontmatter, re.M)
        title = re.search(r'^title:\s*["\'](.*)["\']$', frontmatter, re.M)
        if ident and title:
            titles[ident.group(1)] = title.group(1)
    return titles


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--section",
        choices=("more", "basics-1", "basics-2", "basics-3"),
        default="more",
    )
    parser.add_argument("--source", type=Path, default=DEFAULT_SOURCE)
    parser.add_argument(
        "--output",
        type=Path,
        help="Preview output directory; does not touch existing pages",
    )
    parser.add_argument(
        "--check",
        action="store_true",
        help="Compare generated pages with the destination without writing",
    )
    args = parser.parse_args()
    if args.check and args.output:
        parser.error("--check and --output cannot be combined")
    destination = args.output or ROOT / "en" / args.section
    titles = make_titles(args.source)
    results = []
    for path in sorted((args.source / args.section).glob("*.mdx")):
        result, unsupported, practice = convert(
            path, path.read_text(), titles, preview=bool(args.output)
        )
        results.append((path, result, unsupported, practice))
    if not results:
        raise SystemExit(f"No MDX files found in {args.source / args.section}")
    if not args.output and any(unsupported for _, _, unsupported, _ in results):
        for path, _, unsupported, _ in results:
            if unsupported:
                print(f"{path.name}: unsupported {dict(unsupported)}")
        print("No files written; use --output for a diagnostic preview.")
        raise SystemExit(1)
    if not args.check:
        destination.mkdir(parents=True, exist_ok=True)
    changed = 0
    for path, result, unsupported, practice in results:
        target = destination / (path.stem + ".typ")
        differs = not target.exists() or target.read_text() != result
        changed += differs
        if not args.check:
            target.write_text(result)
        print(
            f"{path.name}: {'differs' if differs else 'same'}; unsupported={dict(unsupported)}; practice={practice}"
        )
    if args.check and changed:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
