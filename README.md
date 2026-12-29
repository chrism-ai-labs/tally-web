# Tally

**[Try Tally in your browser](https://sai-sentinal-ai.github.io/tally-web/)** · [Watch the 32-second demo](https://sai-sentinal-ai.github.io/tally-web/docs/tally-demo.mp4?v=2) · [Copy the example](#try-it-in-a-minute) · [Roadmap](ROADMAP.md)

[![Download Tally for macOS on Apple silicon (DMG)](docs/download-macos.svg)](https://github.com/chrism-ai-labs/tally-web/releases/latest/download/Tally-macOS-arm64.dmg)
[![Download Tally for Windows x64 (EXE)](docs/download-windows.svg)](https://github.com/chrism-ai-labs/tally-web/releases/latest/download/Tally-Windows-x64-setup.exe)
[![Download Tally portable for Windows x64 (ZIP)](docs/download-portable.svg)](https://github.com/chrism-ai-labs/tally-web/releases/latest/download/Tally-Windows-x64-portable.zip)

The portable ZIP runs without a Tally installer. It requires Microsoft Edge WebView2 Runtime on the PC.

[![Install on Android with Chrome](docs/install-android.svg)](#android)
[![Install on iPhone with Safari](docs/install-iphone.svg)](#iphone)

[Installation guide](#install-tally) · [Release notes and checksums](https://github.com/chrism-ai-labs/tally-web/releases/latest) · [All versions](https://github.com/chrism-ai-labs/tally-web/releases)

[![Watch Tally work out a studio quote in 32 seconds. Three overlapping sheets show the quote, everyday maths and saved formulas.](docs/tally-demo.jpg)](https://sai-sentinal-ai.github.io/tally-web/docs/tally-demo.mp4?v=2)

**When a spreadsheet is too much and a calculator isn’t enough.** A six-hour job becomes eight. Edit one number and Tally updates the labour, tax and total. The working stays on the page.

[Try the interactive guide](https://sai-sentinal-ai.github.io/tally-web/?guide) · Change the hours, add tax and copy the total. The **Quick start** menu has six more examples. No account required.

[Read the source](source/) · [Build your own copy](#build-your-own-copy) · [GPLv3](LICENSE) · [Report an issue](https://github.com/chrism-ai-labs/tally-web/issues) · [Report a security problem privately](SECURITY.md) · [Project home](https://github.com/chrism-ai-labs/tally-web)

## Install Tally

### Mac and Windows

Quit any earlier version from the menu bar or system tray first.

| Platform | Install and open | Show or hide |
| --- | --- | --- |
| Mac with Apple silicon | Open the DMG, drag Tally to Applications and launch it once. | Control + Option + Space |
| Windows x64 | Run the setup EXE, then open Tally from Start. | Ctrl + Alt + Space |
| Windows x64 portable | Extract the [ZIP](https://github.com/chrism-ai-labs/tally-web/releases/latest/download/Tally-Windows-x64-portable.zip) to a writable folder. Run **Tally.exe**. Requires WebView2. | Ctrl + Alt + Space |

The Mac app is ad-hoc signed and lacks Apple notarisation. Both Windows editions are unsigned. If your system blocks installation, [use the web app](https://sai-sentinal-ai.github.io/tally-web/). Installed editions start at login by default. The menu can switch this off.

**Moving the portable edition** · Choose **Quit** from the system tray, then move the whole extracted folder. The app keeps sheets, settings, a launch backup and the WebView profile in **Data** beside Tally.exe. Keep that folder private. For upgrades, back it up first and replace only the executable. The portable copy skips automatic startup and has separate sheets from the installed edition.

Desktop sheets stay on this device. The browser keeps its own separate sheets.

### Android

1. [Open Tally](https://sai-sentinal-ai.github.io/tally-web/) in **Chrome**.
2. Tap **⋮** beside the address bar, then **Install and create shortcut** → **Install**. Some versions call the first option **Add to Home screen**.
3. Open Tally from your home screen while online and let it finish loading before going offline.

### iPhone

1. [Open Tally](https://sai-sentinal-ai.github.io/tally-web/) in **Safari**.
2. Tap **Share** → **Add to Home Screen**. If Share is hidden, open the page menu first.
3. Turn on **Open as Web App** if shown, then tap **Add**.
4. Open Tally from your Home Screen while online and let it finish loading before going offline.

Both phones install Tally as a **progressive web app (PWA)**. If you opened the link inside another app, switch to Chrome on Android or Safari on iPhone to see the install options.

## Set up with an agent

Paste this into Claude Code, Codex, Antigravity, OpenCode or another coding agent with terminal access.

```text
Install Tally from the latest stable release of chrism-ai-labs/tally-web.
Check my OS and CPU first. Use the DMG for Apple silicon or the setup EXE
for Windows x64. If portable was requested, use the Windows x64 portable
ZIP. Extract to a fresh folder after verification. Keep existing Data safe.
Download SHA256SUMS.txt from the same release and verify the selected file
before running or extracting it. Stop on any mismatch. Tell me about signing
and ask before replacing an existing installation. Keep my sheets intact.
Respect the OS security checks. If this machine isn't supported or the
installer is blocked, give me https://sai-sentinal-ai.github.io/tally-web/
instead. Show me how to open Tally with the keyboard shortcut.
```

<details>
<summary>Run the web app from source</summary>

```text
Run https://github.com/chrism-ai-labs/tally-web locally for me.
Read the README and use a fresh checkout. For this session only,
unset VITE_SUPABASE_URL and VITE_SUPABASE_KEY to keep sync off.
From source/ with Node 22, run npm ci, npm test and npm run build:web.
Start npm run dev -- --host 127.0.0.1 and check the local URL.
If you can use a browser, check that 15% of $240 gives $36 in
a fresh profile. Leave the server running if possible.
Give me the link, what you verified and how to stop and restart it.
```

Use the same address each time to see your local sheets. The hosted app and your local copy store sheets separately.

</details>

<details>
<summary>Want your agent to build a native installer from source?</summary>

```text
Build the desktop version of https://github.com/chrism-ai-labs/tally-web
for this Mac or Windows PC. Follow the README’s desktop instructions
from source/ in a fresh checkout. Check the Tauri 2 prerequisites
first and ask before changing system tools. For this session only,
unset VITE_SUPABASE_URL and VITE_SUPABASE_KEY. Run npm ci and npm test,
then build the installer for this OS. Verify it and show me the file.
Leave installation, distribution signing and notarisation to me.
```

</details>

## Try it in a minute

[Open Tally](https://sai-sentinal-ai.github.io/tally-web/) and paste the quote from the demo into a new sheet.

```text
# Studio quote
materials = $340
hours = 6
labour = hours * $85
subtotal = materials + labour
tax = 15% of subtotal
subtotal + tax
```

The total is **$977.50**. Change `hours` to `8` and it becomes **$1,173**. Every line that uses your hours updates with it.

| Try this | What you get |
| --- | --- |
| `15% of $240` | A percentage of a price |
| `4 kg in g` | A unit conversion |
| `margin(60, 100)` | The margin on a sale |
| `for margin(cost, price) = 40% what should price be?` | Solve backwards after defining `cost = 60` and `price = 80` |

### Take it with you

- **Web** · Open the [live calculator](https://sai-sentinal-ai.github.io/tally-web/). No account is required for local sheets. Start typing on a blank sheet or select **Try the guide**. The button reads **Guide** after the first edit or visit to the tutorial.
- **Phone** · Add Tally to your home screen on [Android](#android) or [iPhone](#iphone) to use it offline.
- **Windows and Mac** · [Install the desktop app](#mac-and-windows) to bring up a sheet over another window.

<details>
<summary>See the phone layout</summary>

<img src="docs/mobile.png" width="360" alt="The same workshop calculation on a phone, with answers on the right.">

</details>

Sheets are stored on your device. Clearing site data can remove them. Keep a separate copy of anything important. Public sync sign-ups are not offered. The hosted web app keeps **Team sign-in** under **On this device** for existing project team accounts. Public desktop downloads store sheets locally. Self-hosters can configure their own sync service.

## Build your own copy

Use Node.js 22 and npm. The web build works without credentials.

```sh
git clone https://github.com/chrism-ai-labs/tally-web.git
cd tally-web/source
npm ci
npm test
npm run build:web
npm run dev
```

Open the address printed by Vite. The web build goes to `source/dist/`. The deployed site at the repository root uses relative paths so existing home-screen installations keep working.

### Desktop

Install the [Tauri 2 prerequisites](https://v2.tauri.app/start/prerequisites/) for your platform, including Rust. From `source/`, run `npm run tauri dev` to test the app. To build an installer, choose the appropriate command.

```sh
# Windows
npm run tauri build -- --bundles nsis
# Windows portable (run the resulting src-tauri/target/release/tally.exe in a writable folder)
npm run tauri build -- --no-bundle --features portable
# macOS
npm run tauri build -- --bundles app,dmg
```

### Optional sync

Use a separate Supabase project you control. Review [the schema and access policies](source/supabase/migrations/001_sync.sql) before applying them. Configure email one-time codes. Set `VITE_SUPABASE_URL` and `VITE_SUPABASE_KEY` in `source/.env.local` and rebuild. Set the confirmation and magic link templates to include the one-time code. For an existing-account-only sign-in form, build with `VITE_TEAM_SYNC=true`. Configure sign-up restrictions separately on the server. Use only a publishable key. Vite embeds both values in the client. Never put service credentials in client configuration.

## Inside Tally

- [Expression engine and tests](source/src/engine/) cover operators, names, units, percentages and solving for a variable.
- [Desktop shell](source/src-tauri/) handles the shortcut, tray, menus and local files.
- [Sync and merge tests](source/src/sync/) cover how sheets reconcile across devices.

## Releases

The [release workflow](https://github.com/chrism-ai-labs/tally-web/actions/workflows/desktop.yml) builds and checks both installers and the portable ZIP together. See the [release guide](docs/releasing.md) and [roadmap](ROADMAP.md).

## Licence

Copyright © 2026 [Chrism AI](https://github.com/chrism-ai-labs). Tally is free software under the [GNU General Public License, version 3 only](LICENSE). It comes without warranty. Third-party dependencies retain their own licences. See the [web dependency notices](THIRD_PARTY_NOTICES.md).
