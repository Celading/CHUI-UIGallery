# CHUI UI Gallery

CHUI UI Gallery is the interactive component and motion catalogue for
[CangHui](https://github.com/Celading/CangHui). It exercises the public widget
APIs through a small application package and a pinned Git dependency. The
project contains no framework checkout or vendored CangHui source.

![Desktop layout catalogue](screenshots/layout-desktop.png)

## What It Covers

- 60 named visual specimens across Actions, Inputs, Navigation, Data, Layout,
  Feedback, Date & Media and Symbols.
- Editable text, selection, tables, trees, reordering, rich text and temporal
  controls with application-owned state.
- Standard and virtualized composition through stacks, grids, scrolling,
  split panes, keyed collections and animated reveals.
- Menus, contextual commands, modal focus, toasts, images and immediate canvas
  drawing.
- Basic, Standard and Full motion expression.
- Light/dark themes and Compact, Medium and Expanded logical viewports.
- kMode and component probes for deterministic checks before window
  construction.

## Get Started

Install the reviewed `cuic` command, then build the Gallery as a normal remote
consumer:

```bash
curl -fsSL https://raw.githubusercontent.com/Celading/CangHui/b6b52bb0b0300ee984e9cd405caab0f7275654cd/scripts/install-cuic.sh | \
  bash -s -- --ref b6b52bb0b0300ee984e9cd405caab0f7275654cd
export PATH="$HOME/.cjpm/bin:$PATH"
git clone https://github.com/Celading/CHUI-UIGallery.git
cd CHUI-UIGallery
brew install sdl3 sdl3_ttf
cuic doctor macos
cuic build macos
cuic run macos
```

The first build resolves the pinned CangHui commit into the CJPM user cache and
the committed `cjpm.lock` keeps later builds on the same source. Open one
category directly after the build:

```bash
cjpm run -- --preview desktop --section navigation --theme light --motion full
```

Capture deterministic CUI frames:

```bash
./scripts/capture-gallery.sh
```

## Verification

```bash
cuic doctor macos --project .
cuic build macos .
cuic test macos packages/gallery-components
cuic kmode call . gallery.catalogue.count
cuic kmode call . gallery.catalogue.inventory
cuic probe list .
cuic probe run . gallery.primary-button \
  --events $'move-in 80 35\npress 80 35\nrelease 80 35\nassert activation primary-button.click 1'
```

The catalogue inventory, component count and representative action, selection
and navigation probes are the default no-window regression surface. Screenshots
remain the final layout and visual-integrity check rather than the only test
path.

The Android, HarmonyOS and iOS entries are common-layout previews. They do not
claim a native renderer, platform lifecycle, packaging, signing, accessibility
or device acceptance.

## Repository Shape

- `src/`: executable Gallery host.
- `packages/gallery-components/`: reusable reference component package.
- `cjpm.toml` and `cjpm.lock`: pinned remote CangHui dependency.
- `scripts/`: installed-`cuic` bootstrap and deterministic CUI snapshot capture.
- `screenshots/`: reviewed Gallery frames.

## License

MIT. See [LICENSE](LICENSE).
