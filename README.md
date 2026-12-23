# gig-lang.org

Official website and online documentation for the **[Gig Programming Language](https://gig-lang.org)** — a self-hosted (since v0.2), runtime-less, memory-safe systems programming language with structured stackful concurrency.

## Structure

Pure, static HTML5, CSS3, and standalone SVG diagrams — zero JavaScript, zero build step, zero external runtime requests, zero cookies, and zero animations:

- `index.html` — Overview: memory safety & structured concurrency pillars, Zig/Rust/C comparisons, library line counts, and `lib/std` SLOC metrics
- `zig-vs-gig.html`, `rust-vs-gig.html`, `c-vs-gig.html` — Six paired examples per language, with entry points and run instructions
- `install.html` — Self-hosted compiler build instructions, v0.2 quickstart example, and CLI reference
- `docs.html` — Documentation hub with subsection directory:
  - `zig-to-gig.html` — Practical side-by-side Zig → Gig v0.2 guide
  - `gig-migration.html` — Migrating from Gig v0.1 to v0.2 (Proposals 1 & 2)
  - `gig-keywords.html` — Reference for Gig's 12 new reserved keywords and C11 lowering
  - `zig-keywords.html` — Reference for the 41 retained and 5 removed Zig keywords
  - `gig-vs-zig.html` — Semantic comparison and self-hosted 5-stage `GIR` → `AIR` verification pipeline
  - `stdlib.html` — Pure-Gig standard library architecture, SLOC study, and module status
  - `status.html` — Subsystem readiness chart, self-hosted v0.2 compiler status, and roadmap
- `source.html` — Open-source repositories, compiler tree layout, and verification suites
- `support.html` — Founding sponsor, institutional stewardship, donors roster, sponsorship enquiries, and Bitcoin donations
- `blog.html` — Release index
  - `gig-0-1.html` — Ownership and structured concurrency in a request handler
  - `gig-0-2.html` — Checked local updates and grouped joins
  - `gig-0-2-0.html` — Gig v0.2.0 release announcement, benchmarks, and downloads
  - `gig-self-hosted.html` — How the Gig compiler became self-hosted in v0.2.0 (`gigc`)
- `examples/` — Downloadable source files for the comparisons. Each file combines one column of examples and its entry point in page order.
- `style.css` — Shared emerald-accented technical stylesheet
- `logo.svg` — Official Gig F-clef vector emblem
- `diagrams/` — Responsive desktop and mobile technical SVG diagrams

## License & Attribution

Created by **Dr Maxim Orlovsky**.  
© 2026 [UBIDECO Labs](https://ubideco.org), Institute for Distributed and Cognitive Systems, Switzerland.  
Released under the MIT License.
