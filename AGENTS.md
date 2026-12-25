# simple-css: agent instructions

`simple.css` is the whole library: one hand-written CSS file, with no build
step. `index.html` is the demo page and visual test. See README.md for the
tokens and what gets styled.

## Rules for changing simple.css

- **Keep it all in `@layer simple`.** Consuming sites rely on their unlayered
  CSS always winning.
- **Wrap element selectors in `:where()`** so the library has zero specificity
  and later rules in the layer can specialise without fighting it. Classes and
  attributes that name a variant (`.secondary`, `.outline`, `[role=group]`) can
  stay outside `:where()`.
- **Naming.** Public tokens are `--theme-<role>[-<variant>]`. Private helpers
  are `--_<name>` and are set and read on the same element (for example
  `--_base` and `--_bg` in buttons). Keyframes are `theme-<name>`. Stylelint
  enforces these patterns.
- **Derive colours instead of declaring new ones.** A new colour should be a
  `color-mix(in oklab, …)` of existing tokens unless a theme really needs to
  set it. Mix toward `--theme-text` for hover states and into `--theme-bg` for
  tints. Never use `in oklch` with neutral colours.
- **Use logical properties** (`margin-inline`, `border-block-end`) except where
  the value must not flip in right-to-left text.
- **Use modern CSS that is Baseline widely available:** `light-dark()`,
  `color-mix()`, nesting, `:has()`, `:user-invalid`, `@layer`. Anything newer
  must degrade gracefully without a fallback block.
- **Scope only grows on demand.** Add an element or component only when a
  consuming site uses it, and add it to `index.html` at the same time.
- **Keep Pico's markup conventions** (`role="group"`, `details.dropdown`,
  `dialog > article`, `button[rel=prev]`, `aria-busy`) so the migrated sites
  keep working unchanged.

## Workflow

- `make check` must pass. Then run `make serve` and look at `index.html` in
  light and dark, at phone and desktop widths.
- The repo is `github.com/mlitwin/simple-css`. GitHub Pages serves `main`
  from the repo root (with `.nojekyll`), so `index.html` is the live demo at
  <https://antoninus.org/simple-css/> as soon as `main` is pushed.
- **Releasing:** bump the version in the header comment of `simple.css`, in
  `package.json` and in the README install examples, all together. Commit,
  then tag `vX.Y.Z`. Sites install a tag (`npm install
  github:mlitwin/simple-css#vX.Y.Z` or curl from raw.githubusercontent.com),
  so nothing reaches them until they change the tag.
- Commit and push only when asked. Pushing `main` changes the live demo.

## Consumers

- `../mlitwin.github.io` (antoninus.org) uses it, installed from a tag.
- `../cafe-tortue` (public site and `tools/`) still loads Pico; it's next.
- The `simple-css` skill in `../coding-configuration/ai/claude/skills/`
  tells agents how sites install, theme and extend this library, and how to
  migrate off Pico. Update it when tokens, conventions or the install route
  change.
