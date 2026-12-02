# Manny.Dev

A personal blog built with [Ignite](https://github.com/twostraws/Ignite), a Swift static
site generator, deployed to GitHub Pages at https://mannychau.com.

Ignite's source is vendored at `.build/checkouts/Ignite` — read it before trusting any of
its API. Its published docs have been wrong about several of the points below, and so has
my own recall.

## Commands
- `swift run` regenerates the site into `Build/`.
- `swift test` checks the **generated** site, so `swift run` has to come first — `swift test`
  on its own checks a stale build.
- `Scripts/import-obsidian.py NOTE.md --category tech|life --vault ~/Vault` imports an
  Obsidian note. It writes `published: false` unless given `--publish`.

## Conventions
- Posts live in `Content/tech/` or `Content/life/`. The folder sets the category; a post
  anywhere else is rejected by the tests, and one directly in `Content/` crashes `swift run`.
- The filename is the URL slug and matches the slugified title.
- Never quote a front-matter value (see Known pitfalls).
- The first paragraph of a post becomes its summary in post cards, RSS and the page
  description unless the front matter sets `description:`.
- Ask me before any visual or copy choice on the site rather than picking one.

## Known pitfalls
- `customAttribute(name:value:)` is **internal** to Ignite — `extension HTML` with no
  `public`. The public equivalents are `.attribute(_:_:)`, `.aria(_:_:)` and
  `Link.relationship(.noOpener, .noReferrer)`. Chain `relationship` before `aria`:
  `relationship`/`target` return `Self`, while `aria` returns an erased type.
- A custom `Head { }` **adds to** Ignite's defaults rather than replacing them
  (`includeStandardHeaders` defaults to true). `standardHeaders()` already emits
  `description` and `author`; `socialSharingTags()` already emits `og:site_name`.
  Declaring any of them again silently duplicates the tag.
- `StaticPage.description` defaults to `""`, and `<meta name="description">` is then omitted
  entirely — a page that sets no description ships without one rather than with an empty one.
- Front matter is hand-parsed, not YAML: lines without `key: value` are skipped and values
  are only whitespace-trimmed. A `tags:` block list is therefore dropped **silently** — no
  tags, no error — and `title: "x"` keeps its quotation marks in the rendered title.
- The front-matter fence splits with `maxSplits: 1`, so a `---` rule in the body is safe.
- Tag page titles and descriptions are hardcoded as "Tags" inside Ignite and cannot be set
  from site code.
- Any Markdown rewriting must skip fenced and inline code, or it corrupts the code samples a
  post exists to show. `Scripts/import-obsidian.py` handles this via `outside_code()`.
