# My Website - STATUS

**Last reviewed:** 2026-12-02
**Live:** https://karimmd.github.io/
**Repo:** `git@github.com:karimmd/karimmd.github.io.git`
**Source:** `sidekicks/my-website/`

---

## Structure

```text
my-website/
├── index.html                <- Canonical portfolio landing page
├── publication.bib           <- Publication metadata source
├── llms.txt                  <- Site guide for LLM agents (llmstxt.org format)
├── 20f85e8f64f366bc56871f5ae18983a8.txt  <- IndexNow key file
├── sitemap.xml
├── robots.txt
├── paper-pages/              <- Dedicated paper microsites linked from the main page
│   ├── karim2025ai/
│   ├── karim2026trust/
│   ├── karim2026cantrust/
│   └── karim2026llceiot/
├── README.md
├── LICENSE.md
├── STATUS.md
├── .nojekyll
├── .github/
│   ├── indexnow.sh           <- IndexNow submission script (not published)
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
- Search Console (28 Oct 2026, after push 5873653): ownership verified by HTML tag; `sitemap.xml` submitted (first read pending, shown as "Couldn't fetch" on day one); indexing requested for the homepage and all three paper pages.
- Check on 1 Nov 2026: all four pages (homepage, karim2026cantrust, karim2025ai, karim2026trust) show "URL is on Google". Search Console recorded 61 impressions, 0 clicks, and an average position of 5.5 for 27 to 29 Oct. The sitemap still read "Sitemap could not be read" (last attempt 28 Oct) although the live file is valid, so it was resubmitted on 1 Nov.
- Bing Webmaster Tools (1 Nov 2026): property imported from Search Console under karim.npu@gmail.com (Administrator); `sitemap.xml` imported (Processing); all 13 sitemap URLs submitted through URL Submission.
- GoatCounter (1 Nov 2026): tracking confirmed working with one test visit to `/` (page title prefixed with a horse emoji from the browser tool; ignore it in the stats).
- Bing check on 1 Nov 2026 (later the same day): sitemap status Success, 13 URLs discovered, no errors; Search Performance data pending (about 48 hours).
- Search Console check on 2 Dec 2026 (data 27 Oct to 30 Nov): 10 clicks, 365 impressions, CTR 2.7%, average position 7.2. By page: homepage 8 clicks / 232 impressions, karim2026cantrust 1 / 68, karim2026trust 1 / 25, karim2025ai 0 / 41. Top queries are name searches ("monjurul karim" 3 / 91, "md monjurul karim" 3 / 16); topic queries such as "autonomous agent framework" and "decentralized ai blockchain" show impressions at positions 3 to 10.
- Indexing on 2 Dec 2026: 4 pages indexed. 5 URLs report "Not found (404)", all left over from the old site (`/slides/...`, `/publications/yang2022usercentric.pdf`, `/publications/tahir2018quadrantbased.pdf`, `/publication/zhu2020sdn/`); they do not affect the current pages.
- The Google sitemap still reads "Couldn't fetch" (submitted 1 Nov, never read) although the live file returns 200 with `application/xml` and parses as valid XML. The pages are indexed regardless.
- GoatCounter on 2 Dec 2026 (28 Oct to 2 Dec): 53 visits, including one test visit. Pages: homepage 45, karim2026cantrust 3, karim2026trust 3, karim2025ai 2. Referrers: unknown or direct 32, Google 11, bing.com 4, github.com 2, scholar.google.com 1, WeChat 1. Top locations: United States 20, Canada 5, Taiwan 5, Pakistan 4, Hong Kong 3, Japan 3. Devices: about two thirds desktop, one third phone or tablet.
- Bing Webmaster on 2 Dec 2026 (2 to 30 Nov): 9 clicks, 1.9K impressions, CTR 0.47%; sitemap still 13 URLs discovered, 0 errors. Almost all of it comes from `assets/ccf-2026.pdf` (1.9K impressions, 8 clicks, average position 5.5), the CCF list linked from the recruitment notice, which ranks for Chinese queries such as "ccf推荐期刊和会议目录". The homepage had 15 impressions and 1 click; the recruitment PDF 9 impressions; the CV 3; the paper pages and PDFs 1 or 2 each. Daily impressions fell from about 120 in early November to under 10 by 26 Nov.
- Open: Google sitemap status ("Couldn't fetch").

### Open-access PDFs on the selected list (28 Oct 2026)
- Checked every DOI's license via OpenAlex and the publisher pages; only open-access published versions are hosted. Closed-access papers stay DOI-only.
- Added three entries to the selected list: **Transforming Data Annotation with AI Agents** (Future Internet 17(8):353, after AI Agents Meet Blockchain), **LLM-MalDetect** (IEEE Access 13, after Bitcoin Reimagined), and **Forwarding and Caching in Video Streaming over ICSDN** (Computer Networks 219, after Traffic Flow Optimization).
- `[PDF]` links: Can We Trust Autonomous Agents?, Securing Decentralized Finance, Just-in-Time, AI Agents Meet Blockchain, Transforming Data Annotation, Bitcoin Reimagined, LLM-MalDetect, and the Computer Networks paper. New PDFs live in `assets/papers/` and are listed in the sitemap.
- Also hosted: Bitcoin Reimagined (CC BY), Securing Decentralized Finance (CC BY-NC-ND; ScienceDirect still serves the journal pre-proof), and the Computer Networks paper (CC BY), fetched through Chrome with browser-harness after confirming each license on ScienceDirect.

### Scholar check and paper page: karim2026llceiot (2 Dec 2026)
- Google Scholar lists the karimmd.github.io PDF as a version for 5 of the 8 hosted PDFs: Can We Trust Autonomous Agents?, AI Agents Meet Blockchain, Just-in-Time, LLM-MalDetect, and the Computer Networks paper. Not listed: Transforming Data Annotation, Bitcoin Reimagined, Securing Decentralized Finance. The Trust survey (CSR) already has a free [PDF] on Scholar from the Northumbria repository; the TMC paper has no free version on Scholar.
- Added `paper-pages/karim2026llceiot/` for **LL-CEIoT: Lightweight LLM-Based Collaborative Cloud-Edge Computing for Internet of Things** (IEEE TMC, early access, DOI 10.1109/TMC.2026.3737299). It has the published abstract, Fig. 1 and Fig. 2, a 14-panel results gallery rendered from the accepted-manuscript figure PDFs in `archived/ll-ceiot/latex/`, a summary, a key-results table, highlights, citation formats, and buttons for IEEE Xplore and the GitHub code. No PDF is hosted (IEEE copyright).
- The key-results table uses only numbers that match the plotted figures. The published text's latency figures (250 to 50 ms) and response time (120 ms versus 300 and 350 ms) do not match Fig. 3(a) and Fig. 7(b) (about 76 to 48 ms; about 150, 165 and 210 ms), so the page does not quote them.
- Homepage entry #1 gained `[Page]` and `[Code]` links; `sitemap.xml` lists the new page (14 URLs).
- Same day, the page was restructured around the 分布式AI笔记 WeChat article on LL-CEIoT (9 Oct 2026), translated into English: a one-line idea, four headline stat tiles, Why It Matters, How It Works as two decision cards (task placement and layer placement), Three Highlights, then results, abstract, keywords and citation. Each claim from the article was checked against the paper first (value density, FFN 4-bit compression, the 1.04% optimality gap and 351x speedup from the supplementary SCIP study, the 5.1-point gain over fixed 8-bit). No on-page source note. Publication date set to 24 Sep 2026 (online).

### AI-assistant discoverability (2 Dec 2026)
- Requested by Karim's professor: make the paper pages easier for AI assistants and LLM agents to find, quote and cite.
- Added a "Questions This Paper Answers" section to all four paper pages (6 questions each on LL-CEIoT, Can We Trust and Trust to Augmentation; 5 on AI Agents Meet Blockchain), placed after the summary or highlights and before the abstract or keywords. Each answer names the paper or framework and is checked against the source: the LL-CEIoT main and supplementary `.tex` files (`archived/ll-ceiot/`), the hosted PDFs of the two Future Internet papers, and the existing text of the Trust page. No LL-CEIoT latency or response-time figures are quoted.
- Each page has a matching `FAQPage` JSON-LD block whose question and answer text is identical to the visible text (checked by script).
- Added the verbatim published abstract as `abstract` in each page's `ScholarlyArticle` JSON-LD, and fixed the truncated `headline` in the Trust page's JSON-LD.
- Added `llms.txt` at the site root: profile summary, the four paper pages with a one-line summary and headline result, the other 15 selected publications with venue, year, DOI and hosted PDF link (one-line summaries only where the hosted PDF's abstract supports them), BibTeX links, and profile links.
- IndexNow prepared, nothing sent: key file `20f85e8f64f366bc56871f5ae18983a8.txt` in the site root and `.github/indexnow.sh`, which submits every sitemap URL to `api.indexnow.org` for `karimmd.github.io` after checking that the live key file matches. Run `bash .github/indexnow.sh --dry-run` to see the request and `bash .github/indexnow.sh` after a push has deployed. The Pages artifact excludes `.github/`, so the script is not public. `publish.yaml` is unchanged.
- Pre-existing layout fix: the footer logo rows of the AI Agents and Trust pages overflowed at phone width (409 px and 513 px layouts at 375 px); a mobile-only CSS rule now lets the logos shrink. On phones the Q&A answers are left-aligned instead of justified.
- `sitemap.xml` lastmod set to 2026-12-02 for the three older paper pages.
- Checked locally: every JSON-LD block parses, tags balance, no console errors (GoatCounter's localhost notice only), no horizontal overflow at 1280 px or 375 px, and `llms.txt` and the key file are served.

---

## Current publication state

- 19 selected papers are listed on the main page.
- All 19 selected papers have DOI links; 8 also have hosted open-access PDFs.
- 4 selected papers have dedicated page links right now: #1, #2, #5, and #10.
- `publication.bib` is the source of truth for the paper metadata.
- The live site matches commit 5873653 (28 Oct 2026). Local, not pushed: the karim2026llceiot page, the homepage links, the sitemap entry, the AI-assistant discoverability work of 2 Dec 2026 (Q&A sections, JSON-LD, `llms.txt`, IndexNow key and script), and STATUS.md notes.

---

## Deployment

- **Trigger:** push to `main`
- **Pipeline:** GitHub Actions -> GitHub Pages
- **Domain:** `karimmd.github.io`
