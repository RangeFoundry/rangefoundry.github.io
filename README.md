# rangefoundry.github.io

The RangeFoundry site at https://rangefoundry.github.io/: a static start page in English (`index.html`) and German (`de/index.html`), and the [Shotbook](https://github.com/RangeFoundry/RangeFoundry/tree/main/shotbook) app at [/shotbook/](https://rangefoundry.github.io/shotbook/).

`.github/workflows/pages.yml` publishes both at every push to `main`. It builds the app from the release tag (such as `v0.6.0`) or the full commit that `shotbook.ref` names: change that line to publish another version, or to go back to an older one. The app keeps the sessions of its users per address, so its address must not change.

`build.sh` also adds the pages on guides, target faces and disciplines (`/guides/`, `/targets/`, `/disciplines/`, and the German ones below `/de/`) and puts them into the sitemap. The app's repository makes them, in `shotbook/apps/search-pages`. For a version of the app without them, `build.sh` takes the links to them out of the start pages.

When you change one of the two start pages, change the other. Their style is in `start.css`. `app-en.png` and `app-de.png` show the example target of the app at 390 px, cut off above the line with the setup. When shared, both pages show the picture that comes with the app, and `og.png` for a version of the app without one.

Open `index.html` in a browser to preview it. GitHub Pages shows `404.html` for every missing address, also below `/shotbook/`, so its paths start at the root. Colors (`tokens.css`), logos and the font come from [RangeFoundry/brand](https://github.com/RangeFoundry/brand). The font is under the [OFL](fonts/OFL.txt), the logos under the [brand license](LICENSES/LicenseRef-Brand.txt).
