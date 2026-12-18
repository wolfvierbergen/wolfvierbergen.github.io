#!/usr/bin/env python3
"""Generate the website (README.md + project pages) from data/cv.yaml.

Usage: python3 make_pages.py   (or `make pages`)

Writes:
  ../README.md                                   the homepage (resume)
  ../Portfolio-for-Github-pages/<webpage>.md     one page per entry with a `webpage:` field

Entries with a `link:` to a hand-written page keep that page; it is not touched.
"""
import re
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent          # portfolio/
SITE = ROOT.parent                              # repository root = website root
PAGES = SITE / "Portfolio-for-Github-pages"
NOTICE = "<!-- Generated from portfolio/data/cv.yaml by portfolio/make_pages.py: edit that file, not this one. -->\n"


def dates(e: dict) -> str:
    start, end = str(e.get("start") or ""), str(e.get("end") or "")
    return f"{start} - {end}" if start and end else start or end


def site_url(personal: dict) -> str:
    return "https://" + str(personal.get("website", "")).removeprefix("https://").rstrip("/")


def page_link(e: dict, base: str) -> str:
    """Site-relative link to the entry's web page, or '' if it has none."""
    if e.get("webpage"):
        return f"/Portfolio-for-Github-pages/{e['webpage']}"
    link = str(e.get("link") or "")
    return link[len(base):] if link.startswith(base) else link


def projects_first() -> bool:
    """Same section order as the PDF: read the switch in main.tex."""
    tex = (ROOT / "main.tex").read_text(encoding="utf-8")
    return bool(re.search(r"^\\projectsfirsttrue", tex, re.M))


def entry_md(e: dict, subtitle: str, base: str, children: list = ()) -> str:
    link = page_link(e, base)
    more = f": [click here for pictures]({link})" if link else ""
    if children:   # the projects get their own pages; the main link is the company site
        more = f": [website]({link})" if link else ""
    lines = [f"### {e['title']} — {subtitle}{more}", dates(e)]
    lines += [f"- {b}" for b in e.get("bullets") or []]
    if children:
        lines.append("- Projects: " + ", ".join(f"[{c['title']}]({page_link(c, base)})" for c in children))
    return "\n".join(lines) + "\n"


def children_of(e: dict, items: list) -> list:
    return [c for c in items if c.get("parent") == e.get("id")]


def readme(cv: dict) -> str:
    p = cv["personal"]
    base = site_url(p)
    out = [NOTICE, f"# {p['name']}\n", f"""<div style="display: flex; flex-wrap: wrap; align-items: start; gap: 20px; margin-bottom: 30px;">
    <div style="flex: 1; min-width: 300px;">
        <p><strong>Date of birth:</strong> {p['birthdate']}<br>
        <strong>Living in:</strong> {p['location']}<br>
        <strong>Phone:</strong> {p['phone']}<br>
        <strong>Email:</strong> {p['email']}<br>
        <strong>LinkedIn:</strong> <a href="https://{p['linkedin']}/">{p['linkedin']}</a><br>
        <strong>GitHub:</strong> <a href="https://{p['github']}">{p['github']}</a></p>
    </div>
    <div style="width: 200px;">
        <img src="profiel_foto.jpg" alt="Profile Photo" style="width: 200px; border-radius: 5px;">
    </div>
</div>

**[Download my resume and portfolio (PDF)](portfolio/main.pdf)**
"""]
    out.append("\n## EDUCATION\n")
    for e in cv.get("education", []):
        out.append(f"**{e['institution']}, {e['location']}** — *{e['degree']}*  \n{dates(e)}\n")

    sections = {
        "EXPERIENCE": [entry_md(e, f"{e['organisation']}, {e['location']}", base,
                                children_of(e, cv.get("experience", [])))
                       for e in cv.get("experience", []) if e.get("resume", True)],
        "PROJECTS": [entry_md(e, e["tagline"], base)
                     for e in cv.get("projects", []) if e.get("resume", True)],
    }
    order = ["PROJECTS", "EXPERIENCE"] if projects_first() else ["EXPERIENCE", "PROJECTS"]
    for name in order:
        out.append(f"\n## {name}\n")
        out.append("\n".join(sections[name]))

    out.append("\n## SKILLS\n")
    for s in cv.get("skills", []):
        out.append(f"### {s['label']}\n{', '.join(s['items'])}.\n")
    out.append("\n## LANGUAGES\n" + "".join(f"- {l['name']} {l['level']}\n" for l in cv.get("languages", [])))
    if cv.get("interests"):
        out.append("\n## INTERESTS\n" + "".join(f"- {i}\n" for i in cv["interests"]))
    return "\n".join(out)


def project_page(e: dict, kind: str, subtitle: str) -> str:
    pf = e.get("portfolio") or {}
    out = [NOTICE, f"# {e['title']}\n", f"*{kind} · {subtitle} · {dates(e)}*\n"]
    out += [line.strip() + "\n" for line in str(pf.get("text") or "").splitlines() if line.strip()]
    if pf.get("facts"):
        out.append("## Key facts\n")
        out.append("".join(f"- **{f['label']}:** {f['value']}\n" for f in pf["facts"]))
    if pf.get("images"):
        out.append("## Pictures\n")
        for i in pf["images"]:
            cap = i.get("caption", "")
            out.append(f"![{cap}](../portfolio/{i['file']})  \n*{cap}*\n")
    out.append("[Back to the resume](/)\n")
    return "\n".join(out)


def main() -> None:
    cv = yaml.safe_load((ROOT / "data" / "cv.yaml").read_text(encoding="utf-8"))
    (SITE / "README.md").write_text(readme(cv), encoding="utf-8")
    written = ["README.md"]
    for kind, key, items in (("Professional experience", "organisation", cv.get("experience", [])),
                             ("Own project", "tagline", cv.get("projects", []))):
        for e in items:
            if not e.get("webpage"):
                continue
            sub = e.get(key, "") + (f", {e['location']}" if e.get("location") else "")
            path = PAGES / f"{e['webpage']}.md"
            path.write_text(project_page(e, kind, sub), encoding="utf-8")
            written.append(str(path.relative_to(SITE)))
    print("Wrote", ", ".join(written))


if __name__ == "__main__":
    main()
