# cdsw: design, web

**How a page or small site made for the web is composed.**

| | |
|---|---|
| Family | design (`cds`, content design system): what is made to last and what the other families draw from |
| Letter | `w`, web |
| Belongs here | web page and small-site composition: first screen, section flow and rhythm, content width and measure, small-screen adaptation, repeating header/sidebars/footer, calls to act, proof, media weight, and link previews |
| Serves | web generation (`cgsw`) and web outlets |
| Border | looks — colour, type, corners, depth, spacing (`cdsl`); UI controls, navigation kind, states, `appearance`, `narrow-layout`, target size, reduced motion (`cdsu`); print pages (`cdsp`); outlines (`cdso`); tone (`cdst`); motion (`cdsm`); journeys (`cdsj`); images (`cdsi`); graphics (`cdsg`); brand (`cdsb`); studies (`cdse`); generated pages (`cgsw`) |

## Layout

| Path | Holds |
|---|---|
| [form.toml](form.toml) | what can be decided for web pages and sites (`category = "web"`) |
| [guide.md](guide.md) | how to describe one well, and where the form comes from |
| [entries/](entries/README.md) | one folder per entry (`entry.toml`, `words.md`, `examples/`; nested folders are sublevels). None yet: names and content are the project owner's |
| [shared/](shared/README.md) | shared modifiers combined with any entry (`entry + shared`). None yet |
| [usual.toml](usual.toml) | what counts when no entry, no style and no word sets a field |
| `rules/`, `context/`, `exemplars/` | design rules, the words about them and accepted examples; content, not part of the tools |
| [tools/](tools/rules-parse.sh) | `rules-parse.sh`: every TOML file under `rules/` parses |

The layout, idea, and feedback loop are shared across categories: `cds/docs/CONCEPT.md`, `cds/docs/LAYOUT.md` and `cds/docs/LOOP.md`.
