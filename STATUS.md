# My Website - STATUS

**Last reviewed:** 2026-06-26
**Live:** https://karimmd.github.io/
**Repo:** `git@github.com:karimmd/karimmd.github.io.git`
**Source:** `sidekicks/my-website/`

---

## Structure

```text
my-website/
├── index.html                <- Canonical portfolio landing page
├── publication.bib           <- Publication metadata source
├── paper-pages/              <- Dedicated paper microsites linked from the main page
│   ├── karim2025ai/
│   ├── karim2026trust/
│   └── karim2026cantrust/
├── README.md
├── LICENSE.md
├── STATUS.md
├── .nojekyll
├── .github/
│   └── workflows/publish.yaml  <- GitHub Pages deploy from `main`
└── assets/
    ├── cv.pdf
    ├── karim.png
    └── siat-logo.png
```

---

## What has been done

### Initial cleanup (25 Jun 2026)
- Flattened the old `github-push/` contents into the repository root.
- Removed duplicate `standalone-portfolio/` copies.
- Fixed the GitHub Actions workflow so Pages deploys from the repo root.

### Profile update (25 Jun 2026)
- Changed the role label on the main page to `Assistant Professor`.
- Updated the experience timeline accordingly.
- Updated the footer year to June 2026.

### Publication corrections (25 Jun 2026)
- #4 now has the IEEE DOI and published page range.
- #7 now shows the published TDSC metadata.
- #8 now shows the published IOTJ metadata.
- #11, #12, and #13 now include their publisher DOI links.

### Paper pages and styling (26 Jun 2026)
- Added `paper-pages/karim2025ai/` for **AI Agents Meet Blockchain: A Survey on Secure and Scalable Collaboration for Multi-Agents**.
- Added `paper-pages/karim2026trust/` for **From Trust to Augmentation: A Comprehensive Survey on Synergistic Integration of Decentralized and Generative Intelligence**.
- Linked those pages from selected publication entries #7 and #2 on the main page.
- Changed the main-page paper-link accent color to `#9c1b34`.
- Reworked the Trust page so it uses the provided tables and affiliation logos from `paper-pages/karim2026trust/`.
- Kept the AI Agents page in the figure-based microsite style used for the reference layout.

### Citation landing page — karim2026trust (26 Jun 2026)
- Removed the PDF download button; only the "Full Text" (publisher DOI) button remains.
- Deleted the old multi-format "Cite Our Paper" section (Elsevier, APA, MLA, Chicago styles).
- Added new "Cite This Paper" section at the end (before logos) with IEEE, APA, BibTeX, and DOI only.
- Added "Research Keywords" section after the Brief Summary.
- Added Google Scholar citation meta tags to `<head>`.
- Created `static/bib/karim2026trust.bib` for downloadable citation.
- Action file at `action/01-website-citation-landing-page.md` documents the task (corrected per Karim's preferences).
- Footer now shows all 5 affiliations: SIAT, UCAS, BIT, Northumbria, City (innopolis/USTB removed).

### Karim2025ai page update (26 Jun 2026)
- Inserted as entry #7 on the main page (shifted entries 7–13 down to 8–14).
- Linked from main index with `[Page]` link to `paper-pages/karim2025ai/`.

### Selected publication correction (26 Jun 2026)
- Corrected entry #6 author order for **Probabilistic Optimization of Top-k Aggregation in Distributed Environments** so Karim is shown as second author.
- Replaced former entry #12 (**DOLPHIN**) with **Traffic Flow Optimization for UAVs in Multi-Layer Information-Centric Software-Defined FANET**, following `publication.bib`, where Karim is also second author.

### Role title and new publications (15 Oct 2026)
- Role label changed to `Assistant Professor (Research)` in the hero and the Experience entry.
- Added first-authored **LL-CEIoT** (IEEE TMC, 2026) and **Can We Trust Autonomous Agents?** (Future Internet 18(10):532, 2026) to the selected list.
- Selected list now opens with TMC, Computer Science Review, CIC-SIoT (IoTJ), MTC-SBC (FGCS), then the new Future Internet paper; the remaining entries keep their previous order.
- `publication.bib` gained `karim2026llceiot`, `karim2026cantrust` and `van2026fast` (Computing 108(9):130, 2026; not in the selected list because Karim is second author). DOIs were checked against Crossref.

### Paper page: karim2026cantrust (28 Oct 2026)
- Added `paper-pages/karim2026cantrust/` for **Can We Trust Autonomous Agents? A Formal Framework for Verifiable Agent Economies** (Future Internet 18(10):532).
- The summary and highlights are translated from the 分布式AI笔记 WeChat article (12 Oct 2026) without an on-page source note; the abstract and figure captions follow the published paper.
- Figures were rendered from the final-proof vector PDFs and numbered as in the published article (CC BY 4.0); the cover image is the graphical overview.
- Linked from selected publication entry #5 on the main page.

### SEO and discoverability (28 Oct 2026)
- Added `sitemap.xml` (homepage, three paper pages, CV) and `robots.txt` (points to the sitemap; asks crawlers to skip `karim2026trust/action/` and `STATUS.md`, which stay publicly reachable).
- Homepage: descriptive title, canonical link, Open Graph tags, and `Person` JSON-LD linking ORCID, Scholar, DBLP, GitHub, and LinkedIn.
- Every paper page has a canonical link, `og:type`, and `ScholarlyArticle` JSON-LD.
- AI Agents page: replaced the template placeholder meta tags, added Google Scholar `citation_*` tags, fixed the placeholder email link, removed the broken Presentation button (its PDF never existed), repaired malformed citation markup, and completed the BibTeX.
- Trust page: removed the hosted Elsevier PDF and its `citation_pdf_url` (the article is not open access).
- Removed unused template files (demo videos, sample PDF, carousel/slider scripts, unused logos) and the jQuery/`index.js` includes that threw a console error; compressed the UCAS logo, the word cloud, and the new page's cover (now `cover.jpg`).
- Gallery arrows and the citation block no longer cause horizontal scrolling on narrow screens.
- Hosted the published CC BY PDFs of both Future Internet papers (`karim2025ai/static/pdfs/karim2025ai.pdf`, `karim2026cantrust/static/pdfs/karim2026cantrust.pdf`), added PDF buttons, pointed `citation_pdf_url` at them, and listed them in the sitemap. The Elsevier paper stays link-only.
- Added GoatCounter analytics (`karimmd.goatcounter.com`) to all four pages; it does not count localhost visits.
- Added the Google Search Console `google-site-verification` meta tag to the homepage. The URL-prefix property `https://karimmd.github.io/` exists in Search Console but is unverified until the tag is live.
- Open: after deploy, verify in Search Console, submit `sitemap.xml`, request indexing for the paper pages, then import the property into Bing Webmaster Tools.

### Open-access PDFs on the selected list (28 Oct 2026)
- Checked every DOI's license via OpenAlex and the publisher pages; only open-access published versions are hosted. Closed-access papers stay DOI-only.
- Added three entries to the selected list: **Transforming Data Annotation with AI Agents** (Future Internet 17(8):353, after AI Agents Meet Blockchain), **LLM-MalDetect** (IEEE Access 13, after Bitcoin Reimagined), and **Forwarding and Caching in Video Streaming over ICSDN** (Computer Networks 219, after Traffic Flow Optimization).
- `[PDF]` links: Can We Trust Autonomous Agents?, Securing Decentralized Finance, Just-in-Time, AI Agents Meet Blockchain, Transforming Data Annotation, Bitcoin Reimagined, LLM-MalDetect, and the Computer Networks paper. New PDFs live in `assets/papers/` and are listed in the sitemap.
- Also hosted: Bitcoin Reimagined (CC BY), Securing Decentralized Finance (CC BY-NC-ND; ScienceDirect still serves the journal pre-proof), and the Computer Networks paper (CC BY), fetched through Chrome with browser-harness after confirming each license on ScienceDirect.

---

## Current publication state

- 19 selected papers are listed on the main page.
- All 19 selected papers have DOI links; 8 also have hosted open-access PDFs.
- 3 selected papers have dedicated page links right now: #2, #5, and #10.
- `publication.bib` is the source of truth for the paper metadata.
- Local changes from 28 Oct 2026 are not yet pushed.

---

## Deployment

- **Trigger:** push to `main`
- **Pipeline:** GitHub Actions -> GitHub Pages
- **Domain:** `karimmd.github.io`
