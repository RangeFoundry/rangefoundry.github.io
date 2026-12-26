# rangefoundry.github.io

The RangeFoundry site at https://rangefoundry.github.io/: one static page, and the [Shotbook](https://github.com/RangeFoundry/RangeFoundry/tree/main/shotbook) app at [/shotbook/](https://rangefoundry.github.io/shotbook/).

`.github/workflows/pages.yml` publishes both at every push to `main`. It builds the app from the release tag (such as `v0.6.0`) or the full commit that `shotbook.ref` names: change that line to publish another version, or to go back to an older one. The app keeps the sessions of its users per address, so its address must not change.

Open `index.html` in a browser to preview it. Colors (`tokens.css`), logos and the font come from [RangeFoundry/brand](https://github.com/RangeFoundry/brand). The font is under the [OFL](fonts/OFL.txt), the logos under the [brand license](LICENSES/LicenseRef-Brand.txt).
