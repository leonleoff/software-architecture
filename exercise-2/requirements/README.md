# Dance Teacher – Requirements

Team Vienna, Software Architecture Lab WS 2026/27, Sheet 2 (due 11.12.2026).

Dance Teacher helps a learner practise a dance routine on their own: it compares
the learner's movement with a reference video of the dance and shows what to
correct.

The consolidated specification follows the outline of IEEE Std 830-1998. Every
artifact below also appears there; when you change one, change the other.

## Folders

| File or folder | Contents | Task | Status |
|---|---|---|---|
| `requirements-specification.pdf` | The consolidated specification (source: `.tex` next to it) | all | started |
| `stakeholders/` | Stakeholder table with concerns, priority and conflicts; stakeholder matrix | 2 | draft |
| `sources/` | Other requirements sources (systems, regulations, standards, documents) | 3 | to do |
| `models/` | Domain model with glossary, goal model, use case diagram | 4, 5, 6 | to do |
| `use-cases/` | Textual specifications of three main use cases | 6 | to do |
| `requirements/` | Functional and non-functional requirements | 7, 8 | to do |
| `validation/` | Verification and validation report | 9 | to do |
| `traceability/` | Goals, use cases and requirements linked | 10 | to do |
| `ai-usage/` | Which AI tools and models were used, for what, and how it was checked | 1, 11 | started |

Start with `requirements-specification.pdf`; it refers to the files here.

## Building the PDFs

`sh build.sh` in the repository root builds every LaTeX document. The PDFs of
this folder (`requirements-specification.pdf`,
`stakeholders/stakeholder-matrix.pdf`) are placed next to their sources; they
are not committed, CI builds them on every push.

For ILIAS: build, then zip this `requirements/` folder without the `build/`
folders.
