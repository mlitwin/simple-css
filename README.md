# simple.css

One plain CSS file that styles semantic HTML: typography, links, code, tables,
forms, buttons, `role="group"`, `<article>` cards, `<details>` dropdowns,
`<nav>`, `<dialog>` and `aria-busy` spinners. Sites theme it by setting a
handful of `--theme-*` custom properties.

It replaces [Pico CSS](https://picocss.com), which was archived at v2.1.1 in
October 2026. It keeps Pico's look and its markup conventions, but covers only
what our sites use: about 800 readable lines, 5 KB gzipped (Pico's minified
file is 12 KB gzipped).

Demo page, with every element in light and dark:
<https://antoninus.org/simple-css/>

## Installing

Sites keep their own copy of the file, pinned to a release tag. Nothing loads
it from a CDN at runtime.

**With npm** (for a site that already has a `package.json`), install straight
from GitHub:

```sh
npm install --save-dev github:mlitwin/simple-css#v0.1.0
```

The file is then at `node_modules/simple-css/simple.css`
(`import "simple-css"` resolves to it). Copy it into the site's output in the
build step.

**Without npm**, download the tagged file into the site and commit it:

```sh
curl -fsSL https://raw.githubusercontent.com/mlitwin/simple-css/v0.1.0/simple.css -o css/simple.css
```

To upgrade, change the tag and repeat. Releases are listed at
<https://github.com/mlitwin/simple-css/tags>.

## Using it

```html
<meta name="color-scheme" content="light dark">
<link rel="stylesheet" href="/css/simple.css">
<link rel="stylesheet" href="/css/site.css">
```

Everything is inside `@layer simple`. Unlayered CSS beats layered CSS whatever
the specificity, so a site's own rules always win. You don't need to match the
library's selectors or use `!important`.

## Theming

Set the input tokens in an ordinary `:root` rule in the site's CSS. Use
`light-dark()` when the light and dark values differ:

```css
:root {
  --theme-bg:          light-dark(#eef2f3, #101a1c);
  --theme-text:        light-dark(#212b2e, #d9e4e2);
  --theme-muted:       light-dark(#5c6b6e, #8fa8a4);
  --theme-border:      light-dark(#c9d6d6, #2a3d3d);
  --theme-primary:     light-dark(#0f766e, #14b8a6);
  --theme-on-primary:  light-dark(#fff, #06211d);
}
```

The colour scheme follows the OS. To force one, put `data-theme="light"` or
`data-theme="dark"` on `<html>` or any element. `data-theme="auto"` or no
attribute follows the OS.

### Input tokens

| Token | Use |
|---|---|
| `--theme-bg` | Page and card background |
| `--theme-text` | Body text |
| `--theme-heading` | Headings (defaults to `--theme-text`) |
| `--theme-muted` | Captions, secondary text, placeholders |
| `--theme-border` | Rules, table lines, card edges |
| `--theme-primary` | Links, primary buttons, focus, checkbox accent |
| `--theme-on-primary` | Text on a primary background |
| `--theme-secondary`, `--theme-on-secondary` | `.secondary` buttons |
| `--theme-danger`, `--theme-success`, `--theme-warning` | Invalid fields, `del`/`ins`, `mark`, site status text |
| `--theme-shadow-color` | Tint of `--theme-shadow` |
| `--theme-font-family`, `--theme-font-mono` | Font stacks |
| `--theme-font-size` | Root size (grows from 100% to 131.25% with the viewport) |
| `--theme-line-height` | Body line height |
| `--theme-space` | The spacing unit for margins and padding |
| `--theme-radius`, `--theme-border-width`, `--theme-outline-width` | Shape |
| `--theme-control-padding-block`, `--theme-control-padding-inline` | Inputs and buttons |
| `--theme-container-width` | Maximum width of `.container` |
| `--theme-transition` | Hover and focus transitions |

### Derived tokens

These are computed from the input tokens, so a theme rarely sets them. Mixing
toward `--theme-text` darkens a colour in light mode and lightens it in dark
mode.

| Token | Derived as |
|---|---|
| `--theme-primary-hover` | primary mixed 25% toward text |
| `--theme-primary-underline` | primary at 50% opacity |
| `--theme-focus` | primary at 50% opacity, for focus rings |
| `--theme-surface` | text mixed 4% into bg: code, inputs, card bands |
| `--theme-control-border` | text mixed 25% into bg: input borders |
| `--theme-mark-bg` | warning mixed 30% into bg |
| `--theme-shadow` | card and dropdown shadow |

Derived tokens are computed once, on `:root`. If you change an input token on
a subtree, the derived tokens there keep their `:root` values. Set the derived
tokens on that subtree as well.

## What's styled

| Markup | Result |
|---|---|
| `.container` | Centred column, up to `--theme-container-width` |
| `body > header/main/footer` | Vertical padding |
| `button`, `[role=button]`, `input[type=submit/button/reset]` | Primary button; add `.secondary` and/or `.outline` |
| `input`, `select`, `textarea`, `label`, `fieldset`, `legend` | Full-width fields; `aria-invalid` and `:user-invalid` show the danger border |
| `[role=group]` | Controls joined in one row |
| `article` (with optional `> header`, `> footer`) | Card |
| `details`, `details.dropdown > summary + ul` | Disclosure; dropdown menu panel |
| `nav > ul` | Row of links, first and last lists pushed apart |
| `dialog` (opened with `showModal()`), `dialog > article` | Modal card with blurred backdrop; `button[rel=prev]` or `.close` in the header is the close icon |
| `[aria-busy=true]` | Spinner before the content; a busy `<table>` dims instead |

Pico features that are left out: the grid, tooltips, switches, styled range
sliders, progress bars, accordion styling, colour utility classes, the 20
themes and Sass. Add one only when a site needs it.

## Developing

```sh
make install   # stylelint
make check     # lint
make serve     # demo page at http://localhost:8000/
```

`index.html` shows every element in scope. Check it in light and dark after
every change.
