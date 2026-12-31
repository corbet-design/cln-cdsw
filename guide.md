# How to describe a web page or site

## 1. What web decides, and the border

`cdsw` describes how a page or small site made for the web is composed: what the first screen promises and shows, how sections arrange and breathe, how wide content and prose run, how narrow viewports adapt composition, what repeats in the header, sidebars, and footer, where calls to act and proof sit, where visuals and code stand, how light and dark bands work, how heavy a page may be, and how shared links and machine endpoints look.

| Neighbour | What stays there | How `cdsw` meets it |
|---|---|---|
| `cdsl` look | colours, base polarity, typefaces, scale, corners, borders, depth, spacing | `look` (`ref`) supplies visual tokens; `cdsw` owns `content-width`, `measure`, and `band-polarity` |
| `cdsu` ui | navigation kind, controls, feedback, states, `appearance` switching, `narrow-layout` collapse, `target-size`, `reduced-motion` | `ui` (`ref`) supplies interactive shell and `appearance`; `cdsw` owns header/footer slots, sidebars, and `small-screen` composition shifts |
| `cdsp` page | print sheet formats, margins, spreads, pagination, bleed, fold marks | never mixed into screen composition; pair in a style when a web page also outputs print |
| `cdso` outline | ordered rhetorical parts, progression, unit budgets, fixed vs optional presence | optional `outline` (`ref`); `cdsw` sets spatial `section-flow`, `section-rhythm`, and `section-budget` |
| `cdst`, `cdsm`, `cdsj`, `cdsi`, `cdsg` | writing tone, motion curves, visitor journeys, picture styles, exact graphics | paired in a style (`ui` also links `cdsm`); `cdsw` decides where visuals, code, and proof sit |

Which framework or static-site generator builds the HTML (`cgsw`, Astro, plain HTML) is never a field here.

## 2. Where to start: essence and the first five

Fill `essence` (`character`, `signature`, `never`) first: those three already make an entry comparable and mixable. Next, pick the five structural fields that set a web composition apart at a glance:

1. **`look`**: `cdsl` visual base (`ground`, `ink`, `accent`, typefaces, spacing).
2. **`ui`**: `cdsu` interface shell (`navigation`, `grouping`, `density`, `appearance`, `narrow-layout`).
3. **`page-role`**: `landing`, `product`, `docs`, `article`, `directory`, or `profile`.
4. **`hero-layout`**: `split`, `stacked-centre`, `stacked-left`, `full-bleed`, `minimal-title`, or `none` (when `none`, omit or `clear` `hero-promise`, `hero-anchor`, and `fold-peek`).
5. **`section-flow`**: `stacked-bands`, `continuous-prose`, `multi-column`, or `bento-grid`.

## 3. How to describe one well

- **What prompting guides agree on:** Across Anthropic (`anthropic-frontend`), OpenAI (`openai-frontend`), and Vercel (`v0-prompting`), vague taste adjectives yield generic templates. Specify the concrete `page-role` and audience outcome, declare explicit structural constraints (`content-width`, `measure`, `hero-layout`, `hero-anchor`, `section-flow`, `band-polarity`), and state real copy expectations. Use `words.md` where specific choices matter (for example, keeping prose under 80 characters vs Butterick's 45–90 ch range, reserving cards for repeated items vs `bento-grid`, or ensuring a hero peek vs a self-contained opening viewport).
- **Fields vs `words.md`:** Fields hold structural shape, budgets, and policies. Use `words.md` for what fields cannot hold: exact section sequences (`nav.bar -> header.split -> ...`), whether section order is locked across pages, named slot character budgets, which `cdsl` tokens downstream pages may override, terminal chrome palettes, or breakpoints where specific header/footer slots drop. Pair every `never` ban with its positive habit in `signature` or `words.md`.
- **Examples (`examples/`):** Include 1–3 rendered desktop (`~1280 px`) and narrow mobile (`~360–390 px`) screenshots (or static HTML captures) showing the hero fold and a representative body section. In `example.toml`, name the exact `shows` fields (so the example wins on those points), set `like = true` or `false`, and write a `note` stating what to inspect (for example: hero split alignment, mobile stack order, sticky header height) and what to ignore (sample project name, placeholder copy, or accent hue).

## 4. Sublevels, shared entries, and mixing

- **Sublevels** (`entries/<name>/<sublevel>/entry.toml`) adapt one site family across page roles while keeping its invariants (`essence`, `look`, `ui`, `band-polarity`, `footer-layout`, `script-budget`): `docs/` (`page-role = "docs"`, `hero-layout = "minimal-title"`, `sidebars = ["site-tree", "toc"]`, `code-role = "prose-interleaved"`) or `article/` (`page-role = "article"`, `measure = [55, 72]`, `cta-placement = ["none"]`, `cta-cap = 0`, `clear = ["hero-anchor"]`). Keep mobile adaptations inside the entry's `small-screen` and `ui.narrow-layout` rather than creating a `mobile/` sublevel.
- **Shared entries** (`shared/<name>/entry.toml`) carry portable composition modifiers combined with `+`: `zero-js` (`script-budget = "zero-js"`, `font-loading = "system-only"`, `weight-budget = 60`), `with-toc` (`sidebars = ["toc"]`), or `contrasting-bands` (`band-polarity = "contrasting-bands"`).
- **Mixing (`from` in `cdse`):** Continuous numbers (`content-width`, `measure`, `section-budget`, `cta-cap`, `weight-budget`) and compatible slot lists (`header-slots`, `footer-slots`, `proof-kinds`, `small-screen`, `machine-views`) can blend or union carefully. Take `page-role`, `look`, `ui`, `hero-layout`, `section-flow`, `footer-layout`, `script-budget`, and `font-loading` whole from one parent so sections, headers, and script assumptions do not clash. Always write a fresh `signature` for the blend.

## 5. Sample (invented)

*Invented and named `sample` to show the shape only. Never create folders under `entries/` or `shared/`; names and content are the project owner's.*

```toml
# entries/sample/entry.toml (invented example only)
contract = 1
about = "Fast zero-JS product page with a dark terminal hero and stacked feature bands."
state = "draft"

[fields]
character = ["direct", "technical", "calm", "lightweight"]
signature = "Centred monospace headline and one primary button above a dark terminal demo, zero JavaScript."
never = ["pop-up banners", "multi-column footer directories", "third-party font CDNs"]
look = "sample-slate"
ui = "sample-static-web"
page-role = "product"
content-width = 960
measure = [55, 72]
band-polarity = "alternating"
hero-layout = "stacked-centre"
hero-promise = "outcome"
hero-anchor = "terminal-demo"
fold-peek = "next-section"
section-flow = "stacked-bands"
section-rhythm = "balanced"
section-budget = [4, 7]
small-screen = ["trim-secondary"]
header-behaviour = "static"
header-slots = ["brand-mark", "nav-links", "family-switcher"]
sidebars = ["none"]
footer-layout = "colophon"
footer-slots = ["nav-links", "source-link", "legal"]
cta-placement = ["hero", "inline-sections"]
cta-cap = 1
proof-kinds = ["live-output", "architecture"]
visual-share = "sparse"
visual-placement = ["inline-figure"]
code-role = "install-block"
weight-budget = 50
script-budget = "zero-js"
font-loading = "system-only"
share-card = "large-card"
machine-views = ["none"]
```

## 6. This form follows ...

- **Adopted:** **WHATWG HTML Sections** (`html-sections`) and **WAI-ARIA Landmarks** (`aria-landmarks`); **W3C WCAG 2.2** (`wcag-reflow`: 320 px reflow); **W3C CSS Color Adjustment 1** (`css-color-adjust`); **Open Graph** (`ogp`), **Next.js `generateMetadata`** (`nextjs-og`: `summary_large_image`), and **Schema.org** (`schema-webpage`, `schema-breadcrumbs`, `schema-jsonld`); **web.dev** (`webdev-vitals`, `webdev-budgets`, `webdev-fonts`); **Astro Islands** (`astro-islands`); **NN/g** (`nng-fold`, `nng-scroll`, `nng-fpattern`, `nng-trust`, `nng-visual-hierarchy`); **USWDS** (`uswds-button`); **Butterick** (`butterick-measure`); **Diátaxis** (`diataxis`); **Starlight**, **Docusaurus**, and **Tailwind CSS** (`starlight-config`, `starlight-i18n`, `docusaurus`, `tailwind-maxwidth`); **Sitemaps**, **RSS 2.0**, **llms.txt**, and **MCP** (`sitemaps`, `rss-spec`, `llmstxt`, `mcp-intro`); and prompting guides from **Anthropic**, **OpenAI**, and **Vercel v0** (`anthropic-frontend`, `openai-frontend`, `v0-prompting`).
- **Departures and border:** Visual tokens live in `cdsl` (`look`), interactive controls, `navigation` shell, runtime `appearance` switching, and `narrow-layout` collapse live in `cdsu` (`ui`), rhetorical section order and fixed-vs-optional slot presence live in `cdso` (`outline`), and print geometry lives in `cdsp`. Site-specific data (contact registries, per-project hue slots, and the design rules under `rules/`, `context/` and `exemplars/`) stays out of `form.toml`.
