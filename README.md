# CHUI UI Gallery

CHUI UI Gallery is the interactive component and motion catalogue for
[CangHUI](https://github.com/Celading/CangHui). It exercises the real public
widget APIs through a normal CJPM component package instead of a private demo
surface.

![Desktop navigation](screenshots/navigation-desktop.png)

## What It Covers

- Actions: Button, IconButton, Chip and Badge.
- Selection: Checkbox, Switch, RadioButton, Slider, Stepper, Picker and Rating.
- Navigation: Breadcrumb, Pagination and StepIndicator.
- Feedback: Progress, Accordion and Dropdown specimens.
- Basic, Standard and Full motion expression.
- Light/dark themes and Compact, Medium and Expanded logical viewports.
- kMode list, describe and call endpoints before window construction.

## Get Started

Clone with the pinned framework submodule:

```bash
git clone --recurse-submodules https://github.com/Celading/CHUI-UIGallery.git
cd CHUI-UIGallery
brew install sdl3 sdl3_ttf
./scripts/bootstrap-macos.sh
cjpm run
```

If the repository was cloned without submodules:

```bash
git submodule update --init --recursive
```

Open one category directly:

```bash
cjpm run -- --preview desktop --section navigation --theme light --motion full
```

Capture deterministic CUI frames:

```bash
./scripts/capture-gallery.sh
```

## Verification

```bash
cjpm build
cd packages/gallery-components
cjpm test
```

The Android, HarmonyOS and iOS entries are common-layout previews. They do not
claim a native renderer, platform lifecycle, packaging, signing, accessibility
or device acceptance.

## Repository Shape

- `src/`: executable Gallery host.
- `packages/gallery-components/`: reusable reference component package.
- `vendor/CangHui/`: pinned public framework submodule.
- `scripts/`: macOS dependency bootstrap and deterministic CUI snapshot capture.
- `screenshots/`: reviewed Gallery frames.

## License

MIT. See [LICENSE](LICENSE).
