# Status
**Updated:** 2026-12-29
**State:** active
**Summary:** Chrism AI publishes Tally’s web and desktop source under GPLv3.
**Next:** Test shortcut behaviour and upgrades on each desktop platform. See the [proposed roadmap](ROADMAP.md).

## Done recently

- Tally Web starts on a blank sheet. **Try the guide** opens practice on request. Direct guide links still work, recent sheets reopen as before and desktop keeps its first-run tutorial.

- Added a [three-step practice sheet](https://sai-sentinal-ai.github.io/tally-web/?guide) to the web app and desktop source. Hours and tax recalculate as you type. Practice stays out of History until you choose **Open in new sheet**. Existing 0.6.0 desktop downloads retain the earlier guide.

- Centred the web sheet on wide screens and capped its width at 760px. Phones keep the available width. Added a portable ZIP download button and moved the hosted team login under **On this device**. [Portable Windows request](https://github.com/chrism-ai-labs/tally-web/issues/1) completed in 0.6.0.

- Released [Tally 0.6.0](https://github.com/chrism-ai-labs/tally-web/releases/tag/v0.6.0) with a Windows portable ZIP, interactive guide, a direct GitHub link and protections for unsaved work. Verified all 92 automated tests and offline reopening on Chromium and WebKit.

- Added [Android](README.md#android) and [iPhone](README.md#iphone) installation steps beside the desktop downloads. The demo ends with desktop and mobile options and a QR code for the live app.
- Fixed first-launch offline use by saving the web app’s scripts and styles on the first online visit.

- Added a [security policy](SECURITY.md) and a private reporting option for web and desktop users.

- Published [Tally 0.5.0](https://github.com/chrism-ai-labs/tally-web/releases/tag/v0.5.0) for Apple silicon Macs and Windows x64. Added automated packaging, checksums, downloads and a [release guide](docs/releasing.md).

- Linked the [live calculator](https://sai-sentinal-ai.github.io/tally-web/) and [32-second demo](https://sai-sentinal-ai.github.io/tally-web/docs/tally-demo.mp4) above the setup instructions. The example uses the same studio quote as the film.

- [Chrism AI](https://github.com/chrism-ai-labs/tally-web) now hosts the project and setup prompts.

- Added local web and desktop setup prompts. Checked the local calculation in fresh desktop and mobile browser profiles.

- Published the source alongside the web app. Verified the calculation and sync tests and a clean web build.

## Where it runs

GitHub Pages serves the web app at the [existing address](https://sai-sentinal-ai.github.io/tally-web/). Get desktop installers from [GitHub Releases](https://github.com/chrism-ai-labs/tally-web/releases/latest).
