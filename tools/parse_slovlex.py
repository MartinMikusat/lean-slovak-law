#!/usr/bin/env python3
"""
Semantic HTML parser for Slov-Lex consolidated legal instruments (static.slov-lex.sk).

Extracts:
- Structural hierarchy: sections (§ / Čl.) with context (body vs. priloha-N),
  subdivisions (odsek, pismeno, bod, pododsek), repealed placeholders
- Canonical DOM anchors & footnotes (#poznamky.poznamka-*)
- Tagged cross-references (internal, footnote, external SK/ZZ, non-ZZ/OP/EU)
- Untagged Slovak plain-text citations (§ X, čl. X, č. N/YYYY Z. z.)
- Amending-article separation in mixed omnibus acts (so quoted amendment instructions
  are never falsely charged to the host act)

Zero external dependencies (Python 3 stdlib only).
"""

from __future__ import annotations

from html.parser import HTMLParser
import re
from dataclasses import dataclass, field


ZZ_HREF_RE = re.compile(r"/SK/ZZ/(\d{4})/(\d+)(?:/|$|#)")
OP_HREF_RE = re.compile(r"/SK/OP/")
AMEND_INTRO_RE = re.compile(
    r"(sa\s+mení\s+a\s+dopĺňa\s+takto|sa\s+mení\s+takto|sa\s+dopĺňa\s+takto|"
    r"sa\s+vkladá\s+nový|sa\s+nahrádza\s+slov|sa\s+vypúšťa)",
    re.I,
)
REPEALED_TEXT_RE = re.compile(
    r"^(?:§\s*\d+[a-z]*\s*)?(?:čl\.\s*\d+[a-z]*\s*)?"
    r"(?:\(\d+\)\s*)?"
    r"(?:zrušen[ýáé]\b|vypusten[ýáé]\b|zrušuje\s+sa\b|\.{3,}|–|-)\s*"
    r"(?:od\s+\d{1,2}\.\s*\d{1,2}\.\s*\d{4}\.?|zákonom.*)?$",
    re.I,
)

# Plain-text Slovak citation patterns (applied only to text OUTSIDE <a> tags)
PLAIN_EXT_ZZ_RE = re.compile(
    r"(?:č\.\s*)(\d{1,4})/(\d{4})\s*Z\.\s*z\.|č\.\s*(\d{1,4})/(\d{4})\s*Zb\.",
)
PLAIN_INT_PAR_RE = re.compile(
    r"§\s*(\d+[a-z]{0,3})(?:\s+ods\.\s*(\d+))?(?:\s+písm\.\s*([a-z]{1,2})\))?",
)
# Constitutional article citations (Arabic numerals only; never Roman "čl. I" amending-article labels)
PLAIN_INT_CL_RE = re.compile(r"\bčl\.\s*(\d+[a-z]{0,2})(?:\s+ods\.\s*(\d+))?", re.I)
# Commencement sentences in omnibus acts cite sections of other laws inside amending articles
COMMENCEMENT_RE = re.compile(
    r"(?:nadobúda\s+účinnosť|nadobúdajú\s+účinnosť|nabývá\s+účinnosti)",
    re.I,
)
ROMAN_CLANOK_REF_RE = re.compile(r"\b(?:v\s+)?čl\.\s*[IVXLCDM]+\b")
OTHER_ACT_CONTEXT_RE = re.compile(
    r"(?:osobitn\w+\s+(?:predpis|zákon)|zákona\s+č\.|zákonom\s+č\.|predpisu\s+č\.|"
    r"nariadenia\s+(?:vlády\s+)?č\.|vyhlášky\s+č\.|opatrenia\s+č\.|"
    r"občianskeho\s+zákonníka|obchodného\s+zákonníka|trestného\s+zákona|"
    r"trestného\s+poriadku|zákonníka\s+práce|správneho\s+poriadku|"
    r"civilného\s+sporového\s+poriadku|civilného\s+mimosporového\s+poriadku|"
    r"správneho\s+súdneho\s+poriadku|exekučného\s+poriadku|daňového\s+poriadku|"
    r"doterajš\w+\s+predpis|predchádzajúc\w+\s+zákon|zrušen\w+\s+zákon|"
    r"zákona\s+o\s+|vyhlášky\s+o\s+|nariadenia\s+o\s+|ústavy)",
    re.I,
)
HISTORICAL_VERSION_RE = re.compile(
    r"v\s+znení\s+(?:účinnom|platnom)\s+(?:do|ku\s+dňu|pred)"
    r"|(?:predpisov|zákona|nariadenia|vyhlášky|ustanovení|ustanovenia)\s+"
    r"(?:účinn(?:ých|ého|ej|om)|platn(?:ých|ého|ej|om))\s+(?:do|ku\s+dňu|pred)"
    r"|(?:účinn(?:ých|ého|ej|om)|platn(?:ých|ého|ej|om))\s+do\s+\d{1,2}\.",
    re.I,
)


@dataclass
class ParsedSection:
    id: str
    ctx: str
    label: str
    repealed: bool = False
    subs: list[str] = field(default_factory=list)
    text_len: int = 0


@dataclass
class ParsedInstrument:
    iri: str
    citation: str
    title: str
    kind: str
    effective_from: str
    sections: list[ParsedSection] = field(default_factory=list)
    anchors: list[str] = field(default_factory=list)
    footnotes: list[str] = field(default_factory=list)
    internal_refs: list[tuple[str, str]] = field(default_factory=list)       # (site, target_anchor)
    footnote_refs: list[tuple[str, str]] = field(default_factory=list)       # (site, target_footnote)
    external_refs: list[tuple[str, str]] = field(default_factory=list)       # (site, target_iri)
    external_footnote_refs: list[tuple[str, str]] = field(default_factory=list)  # external refs originating in #poznamky
    non_zz_refs: list[tuple[str, str]] = field(default_factory=list)         # OP / EU / URL / other
    amending_article_refs: list[tuple[str, str]] = field(default_factory=list)
    plain_int_refs: list[tuple[str, str]] = field(default_factory=list)      # (site, target_anchor)
    historical_int_refs: list[tuple[str, str]] = field(default_factory=list) # citations explicitly "v znení účinnom do ..."
    plain_ext_refs: list[tuple[str, str]] = field(default_factory=list)      # (site, target_iri)
    cross_anchor_refs: list[tuple[str, str, str]] = field(default_factory=list)  # (site, target_iri, target_anchor)
    commencement_int_refs: list[tuple[str, str]] = field(default_factory=list)   # § cites inside "nadobúda účinnosť" sentences naming čl. I..
    duplicate_sections: list[tuple[str, str, str]] = field(default_factory=list)  # (ctx, label, id)
    amending_articles_skipped: int = 0
    has_predpis_div: bool = False


class _SlovLexHTMLParser(HTMLParser):
    """Streaming DOM parser over the #predpis and #poznamky subtrees of a Slov-Lex HTML page."""

    SECTION_CLASSES = {"paragraf", "ustavnyclanok"}
    SUB_CLASSES = {"odsek", "pismeno", "bod", "pododsek", "pismenoBod"}

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.in_doc = False
        self.in_predpis = False
        self.in_prilohy = False
        self.in_poznamky = False
        self.predpis_depth = 0
        self.prilohy_depth = 0
        self.poznamky_depth = 0
        self.div_depth = 0

        self.has_predpis = False
        self.anchors: list[str] = []
        self.anchor_set: set[str] = set()
        self.footnotes: list[str] = []
        self.footnote_set: set[str] = set()

        # Context stacks: list of (div_depth, kind, id)
        self.ctx_stack: list[tuple[int, str, str]] = []
        self.current_section: ParsedSection | None = None
        self.current_section_depth: int = -1
        self.current_site_stack: list[tuple[int, str]] = []

        # Label capture for section oznacenie
        self.capture_label_depth: int = -1
        self.label_buf: list[str] = []

        # Section text capture (to detect repealed placeholders)
        self.section_text_buf: list[str] = []
        self.in_section_text_depth: int = -1

        # Clanok (article) tracking for mixed amending acts
        self.clanok_depth: int = -1
        self.clanok_id: str = ""
        self.clanok_is_amending: bool = False
        self.clanok_text_probe: list[str] = []
        self.amending_articles_skipped: int = 0

        # Active <a> tracking
        self.in_a = False
        self.a_href = ""
        self.a_class = ""

        # Plain-text buffer per text div (outside <a>)
        self.in_text_div_depth = -1
        self.text_div_chunks: list[str] = []

        self.sections: list[ParsedSection] = []
        self.internal_refs: list[tuple[str, str]] = []
        self.footnote_refs: list[tuple[str, str]] = []
        self.external_refs: list[tuple[str, str]] = []
        self.external_footnote_refs: list[tuple[str, str]] = []
        self.non_zz_refs: list[tuple[str, str]] = []
        self.amending_article_refs: list[tuple[str, str]] = []
        self.plain_int_refs: list[tuple[str, str]] = []
        self.historical_int_refs: list[tuple[str, str]] = []
        self.plain_ext_refs: list[tuple[str, str]] = []
        self.plain_cl_refs: list[tuple[str, str]] = []
        self.cross_anchor_refs: list[tuple[str, str, str]] = []
        self.commencement_int_refs: list[tuple[str, str]] = []

    def _active_ctx(self) -> str:
        parts = []
        for _, kind, cid in self.ctx_stack:
            if kind in ("priloha", "clanok"):
                parts.append(cid)
        return "/".join(parts) if parts else "body"

    def _active_site(self) -> str:
        if self.current_site_stack:
            return self.current_site_stack[-1][1]
        if self.current_section is not None:
            return self.current_section.id
        return "frontmatter"

    def _record_anchor(self, aid: str) -> None:
        if aid and aid not in self.anchor_set:
            self.anchor_set.add(aid)
            self.anchors.append(aid)

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]):
        attr_map = dict(attrs)
        cls_raw = (attr_map.get("class") or "").strip()
        cls_set = set(cls_raw.split()) if cls_raw else set()
        elem_id = (attr_map.get("id") or "").strip()

        if tag == "div":
            self.div_depth += 1

            # Enter #predpis, #prilohy (including #prilohy~1), or #poznamky
            if not self.in_predpis and elem_id == "predpis":
                self.in_doc = True
                self.in_predpis = True
                self.has_predpis = True
                self.predpis_depth = self.div_depth
                self._record_anchor(elem_id)
                return
            if not self.in_prilohy and (elem_id == "prilohy" or elem_id.startswith("prilohy~")):
                self.in_doc = True
                self.in_prilohy = True
                self.prilohy_depth = self.div_depth
                self._record_anchor(elem_id)
                return
            if not self.in_poznamky and (elem_id == "poznamky" or elem_id.startswith("poznamky~")):
                self.in_doc = True
                self.in_poznamky = True
                self.poznamky_depth = self.div_depth
                self._record_anchor(elem_id)
                return

            if not self.in_doc:
                return

            # Record all canonical DOM IDs inside the document body (predpis, prilohy, poznamky, and sibling text blocks)
            if elem_id:
                self._record_anchor(elem_id)

            if self.in_poznamky:
                if "poznamka" in cls_set and elem_id:
                    if elem_id not in self.footnote_set:
                        self.footnote_set.add(elem_id)
                        self.footnotes.append(elem_id)
                    self.current_site_stack.append((self.div_depth, elem_id))
                return

            # Inside #predpis / #prilohy / document body:
            # Track annexes (priloha)
            if "priloha" in cls_set and elem_id:
                self.ctx_stack.append((self.div_depth, "priloha", elem_id))

            # Track top-level clanok (in mixed acts, Čl. II+ may amend other acts;
            # in multi-part statutes like 1950/191, Čl. I / Čl. II restart § numbering)
            if "clanok" in cls_set and elem_id and self.clanok_depth == -1:
                self.clanok_depth = self.div_depth
                self.clanok_id = elem_id
                self.clanok_is_amending = False
                self.clanok_text_probe = []
                self.ctx_stack.append((self.div_depth, "clanok", elem_id))
                self.current_site_stack.append((self.div_depth, elem_id))

            # Track sections (§ / ustavnyclanok)
            if (cls_set & self.SECTION_CLASSES) and elem_id and not self.clanok_is_amending:
                if self.current_section is None:
                    sec = ParsedSection(id=elem_id, ctx=self._active_ctx(), label="")
                    self.current_section = sec
                    self.current_section_depth = self.div_depth
                    self.section_text_buf = []
                    self.current_site_stack.append((self.div_depth, elem_id))

            # Capture section label from paragrafOznacenie / ustavnyclanokOznacenie
            if (
                self.current_section is not None
                and self.capture_label_depth == -1
                and ("paragrafOznacenie" in cls_set or "ustavnyclanokOznacenie" in cls_set)
            ):
                self.capture_label_depth = self.div_depth
                self.label_buf = []

            # Track subdivisions inside current section
            if self.current_section is not None and (cls_set & self.SUB_CLASSES) and elem_id:
                self.current_section.subs.append(elem_id)
                self.current_site_stack.append((self.div_depth, elem_id))

            # Track text div for plain-text citations & repealed detection
            if "text" in cls_set:
                if self.in_text_div_depth == -1:
                    self.in_text_div_depth = self.div_depth
                    self.text_div_chunks = []
                if self.current_section is not None and self.in_section_text_depth == -1:
                    self.in_section_text_depth = self.div_depth

        elif tag == "a" and self.in_doc:
            href = (attr_map.get("href") or "").strip()
            if href:
                self.in_a = True
                self.a_href = href
                self.a_class = cls_raw

    def handle_data(self, data: str):
        if not self.in_doc:
            return

        if self.capture_label_depth != -1:
            self.label_buf.append(data)

        if self.in_section_text_depth != -1:
            self.section_text_buf.append(data)

        # Probe the opening text of a clanok to detect amending articles ("Zákon č. ... sa mení takto:")
        if self.clanok_depth != -1 and not self.clanok_is_amending and self.current_section is None:
            if len(self.clanok_text_probe) < 12:
                self.clanok_text_probe.append(data)
                joined = " ".join(self.clanok_text_probe)
                if len(joined) > 20 and AMEND_INTRO_RE.search(joined):
                    self.clanok_is_amending = True
                    self.amending_articles_skipped += 1

        # Collect plain text OUTSIDE <a> tags for untagged citation scanning
        if self.in_text_div_depth != -1 and not self.in_a and self.in_predpis and not self.clanok_is_amending:
            self.text_div_chunks.append(data)

    def _flush_text_div(self):
        if not self.text_div_chunks:
            return
        text = re.sub(r"\s+", " ", "".join(self.text_div_chunks)).strip()
        self.text_div_chunks = []
        if not text:
            return
        site = self._active_site()

        # Untagged external ZZ citations ("č. 40/1964 Zb.", "č. 300/2005 Z. z.")
        for m in PLAIN_EXT_ZZ_RE.finditer(text):
            num = m.group(1) or m.group(3)
            year = m.group(2) or m.group(4)
            if num and year:
                self.plain_ext_refs.append((site, f"{year}/{int(num)}"))

        # Untagged internal § citations (skip if sentence clearly refers to another statute;
        # separate explicit historical-version citations "v znení účinnom do ...")
        is_commencement = bool(COMMENCEMENT_RE.search(text) and ROMAN_CLANOK_REF_RE.search(text))
        for m in PLAIN_INT_PAR_RE.finditer(text):
            start = max(0, m.start() - 60)
            end = min(len(text), m.end() + 90)
            window = text[start:end]
            if OTHER_ACT_CONTEXT_RE.search(window):
                continue
            par = m.group(1)
            ods = m.group(2)
            pism = m.group(3)
            if ods and pism:
                target = f"paragraf-{par}.odsek-{ods}.pismeno-{pism}"
            elif ods:
                target = f"paragraf-{par}.odsek-{ods}"
            else:
                target = f"paragraf-{par}"
            if HISTORICAL_VERSION_RE.search(window):
                self.historical_int_refs.append((site, target))
            elif is_commencement:
                self.commencement_int_refs.append((site, target))
            else:
                self.plain_int_refs.append((site, target))

        # Untagged constitutional article citations (Arabic numerals only; merged at the end
        # only for instruments that actually contain ustavnyclanok sections)
        for m in PLAIN_INT_CL_RE.finditer(text):
            start = max(0, m.start() - 60)
            end = min(len(text), m.end() + 90)
            window = text[start:end]
            if OTHER_ACT_CONTEXT_RE.search(window) or HISTORICAL_VERSION_RE.search(window):
                continue
            cl = m.group(1)
            ods = m.group(2)
            target = f"ustavnyclanok-{cl}.odsek-{ods}" if ods else f"ustavnyclanok-{cl}"
            self.plain_cl_refs.append((site, target))

    def handle_endtag(self, tag: str):
        if tag == "a" and self.in_a:
            href = self.a_href
            cls = self.a_class
            self.in_a = False
            self.a_href = ""
            self.a_class = ""

            # Only process citation/legal links (ignore UI icons or mailto/tel)
            if "citacnyOdkaz" in cls or href.startswith("#") or "/SK/ZZ/" in href or "/SK/OP/" in href:
                site = self._active_site()
                if self.clanok_is_amending:
                    self.amending_article_refs.append((site, href))
                elif href.startswith("#poznamky."):
                    self.footnote_refs.append((site, href[1:]))
                elif href.startswith("#"):
                    target = href[1:]
                    if target:
                        self.internal_refs.append((site, target))
                else:
                    m_zz = ZZ_HREF_RE.search(href)
                    if m_zz:
                        target_iri = f"{m_zz.group(1)}/{int(m_zz.group(2))}"
                        if self.in_poznamky:
                            self.external_footnote_refs.append((site, target_iri))
                        else:
                            self.external_refs.append((site, target_iri))
                        if "#" in href:
                            fragment = href.split("#", 1)[1].strip()
                            if fragment:
                                self.cross_anchor_refs.append((site, target_iri, fragment))
                    else:
                        self.non_zz_refs.append((site, href))
            return

        if tag == "div":
            if self.in_text_div_depth == self.div_depth:
                self._flush_text_div()
                self.in_text_div_depth = -1

            if self.in_section_text_depth == self.div_depth:
                self.in_section_text_depth = -1

            if self.capture_label_depth == self.div_depth:
                if self.current_section is not None:
                    self.current_section.label = re.sub(r"\s+", " ", "".join(self.label_buf)).strip()
                self.capture_label_depth = -1
                self.label_buf = []

            if self.current_section_depth == self.div_depth and self.current_section is not None:
                sec = self.current_section
                sec_text = re.sub(r"\s+", " ", "".join(self.section_text_buf)).strip()
                sec.text_len = len(sec_text)
                if not sec.label:
                    sec.label = sec.id
                if len(sec_text) <= 140 and REPEALED_TEXT_RE.match(sec_text):
                    sec.repealed = True
                elif sec_text == "" and not sec.subs:
                    sec.repealed = True
                self.sections.append(sec)
                self.current_section = None
                self.current_section_depth = -1
                self.section_text_buf = []

            if self.clanok_depth == self.div_depth:
                self.clanok_depth = -1
                self.clanok_id = ""
                self.clanok_is_amending = False
                self.clanok_text_probe = []

            while self.ctx_stack and self.ctx_stack[-1][0] >= self.div_depth:
                self.ctx_stack.pop()

            while self.current_site_stack and self.current_site_stack[-1][0] >= self.div_depth:
                self.current_site_stack.pop()

            if self.in_predpis and self.div_depth == self.predpis_depth:
                self.in_predpis = False
                self.predpis_depth = 0
            if self.in_prilohy and self.div_depth == self.prilohy_depth:
                self.in_prilohy = False
                self.prilohy_depth = 0
            if self.in_poznamky and self.div_depth == self.poznamky_depth:
                self.in_poznamky = False
                self.poznamky_depth = 0

            self.div_depth -= 1


def parse_instrument_html(
    html: str,
    iri: str,
    citation: str,
    title: str,
    kind: str,
    effective_from: str,
) -> ParsedInstrument:
    # Fast-path slice: jump straight to #predpis so we don't spend CPU parsing the 500KB TOC sidebar
    idx_predpis = html.find('id="predpis"')
    if idx_predpis != -1:
        start = html.rfind("<div", 0, idx_predpis)
        if start != -1:
            html_slice = html[start:]
        else:
            html_slice = html
    else:
        html_slice = html

    idx_footer = html_slice.find('<div id="footer"')
    if idx_footer != -1:
        html_slice = html_slice[:idx_footer]

    p = _SlovLexHTMLParser()
    p.feed(html_slice)
    p.close()

    # Constitutional-article plain citations only apply to instruments that have ustavnyclanok sections
    if any(s.id.startswith("ustavnyclanok-") for s in p.sections):
        p.plain_int_refs.extend(p.plain_cl_refs)

    # Detect duplicate (ctx, label) within the same instrument
    seen: set[tuple[str, str]] = set()
    dups: list[tuple[str, str, str]] = []
    for s in p.sections:
        key = (s.ctx, s.label)
        if key in seen:
            dups.append((s.ctx, s.label, s.id))
        else:
            seen.add(key)

    return ParsedInstrument(
        iri=iri,
        citation=citation,
        title=title,
        kind=kind,
        effective_from=effective_from,
        sections=p.sections,
        anchors=p.anchors,
        footnotes=p.footnotes,
        internal_refs=p.internal_refs,
        footnote_refs=p.footnote_refs,
        external_refs=p.external_refs,
        external_footnote_refs=p.external_footnote_refs,
        non_zz_refs=p.non_zz_refs,
        amending_article_refs=p.amending_article_refs,
        plain_int_refs=p.plain_int_refs,
        historical_int_refs=p.historical_int_refs,
        plain_ext_refs=p.plain_ext_refs,
        cross_anchor_refs=p.cross_anchor_refs,
        commencement_int_refs=p.commencement_int_refs,
        duplicate_sections=dups,
        amending_articles_skipped=p.amending_articles_skipped,
        has_predpis_div=p.has_predpis,
    )
