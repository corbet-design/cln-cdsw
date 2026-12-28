# cdsw: design, web

**The layout for web designs.**

| | |
|---|---|
| Family | design (`cds`, content design system): holds what is made to last and what generators draw from |
| Letter | `w`, web |
| Belongs here | web design rules (`rules/`), prose context (`context/`), and accepted exemplars (`exemplars/`) |
| Border | category-shaped entries belong in the category repositories (`cdsl` looks, `cdsp` pages, `cdsu` ui, `cdsb` brand, `cdsg` graphics, `cdst` tone); generated pages belong to web generators; live studies belong in `cdse` |

## Layout

- [`rules/`](rules/README.md): web design data as `.toml` files (`cds check` validates TOML rules under `rules/`).
- [`context/`](context/README.md): prose guidance in Markdown (`*.md`).
- [`exemplars/`](exemplars/README.md): accepted finished examples (`exemplars/<id>/` with files and `note.md`).
- `.ci/`: TOML validation script ([`.ci/rules-parse.sh`](.ci/rules-parse.sh)).

## The family

Read `cds/docs/CONCEPT.md`, `cds/docs/LAYOUT.md`, and `cds/docs/CONVENTIONS.md`.
