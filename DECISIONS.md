# Decisions

## 2026-12-29 Make the web tutorial optional

A visitor arriving with a calculation can paste immediately. Keep practice behind the Guide button and the direct guide link. Preserve the normal return to recent work. Revert this launch change and redeploy the previous web entry point to restore the earlier prompt.

## 2026-12-29 Separate portable storage and tutorial examples

Build portable Windows as a separate target so moving the folder keeps sheet history, settings and the WebView profile together. Leave the installed app’s data and startup preference alone. Back up only after the saved file passes validation. Run each guide example through the normal calculator, keeping practice outside history until an explicit request opens a new sheet.

## 2026-12-29 Install Tally from the phone browser

Use the same progressive web app on Android and iPhone. The phone buttons lead to browser instructions. Save the scripts and styles during installation because the initial page can load before the service worker takes control. This keeps the calculator available on the first offline launch.

## 2026-12-29 Build both public installers from the same version

Use the tagged source in the Chrism AI repository for the Apple silicon and Windows x64 downloads. The workflow checks both installers before publication. Keep downloadable builds local to the device with no hosted sync settings. Stable asset names let the README point to the latest release without a manual link edit.

## 2026-12-28 Move to Chrism AI

Keep the entire public history in the organisation. The original Pages repository continues to serve the app at the same address so existing home-screen installs and browser storage still work.

## 2026-12-28 Keep local setup separate from the hosted app

A local checkout lets people test the calculator without credentials. Use an isolated browser for the example so setup cannot change an existing sheet. Keep the live app one click away.

## 2026-12-28 Publish the source under GPLv3

Publish the web and desktop source together under `source/`. Retain the existing web address so home-screen installs and browser storage continue to work. Allow anyone to build locally without a sync account.

## 2026-12-28 Limit navigation caching

Only the application homepage can replace the saved offline page. A documentation or source URL must never become the offline calculator.
