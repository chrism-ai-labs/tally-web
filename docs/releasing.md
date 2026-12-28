# Desktop releases

Use the [Desktop release workflow](https://github.com/chrism-ai-labs/tally-web/actions/workflows/desktop.yml) in the Chrism AI repository. Public builds leave hosted sync disabled. The checked-in source and lockfiles travel with each release.

## Prepare a version

1. Update the version in `source/src-tauri/tauri.conf.json`, `Cargo.toml` and Tally’s entry in `Cargo.lock`. Run `npm version --no-git-tag-version X.Y.Z` from `source/` to update both npm files.
2. Check [the release notes](desktop-release.md), including architecture and signing details, and review the roadmap. Run `npm ci`, `npm test` and `npm run build:web` from `source/`.
3. Merge the reviewed files to main. For a trial build, run the workflow from main with **Publish** unticked. The installers are available as workflow artefacts for seven days.

## Publish

Choose one route per version.

- Run the workflow on main with **Publish** ticked. It creates the version tag at the tested commit after both checks pass.
- Or push a new matching tag such as `vX.Y.Z` for the reviewed commit. The tag triggers the same builds and release.

The jobs check the Mac disk image, app signature, version and architecture. On Windows the job runs the installer and checks the installed executable’s version and architecture. The portable test starts the extracted program in two different folders and verifies that each launch reads and backs up a sample sheet and settings beside the executable. The release job attaches both installers, the portable ZIP and `SHA256SUMS.txt`. Keep the filenames stable so the README always downloads the latest release.

### Local Mac fallback

For 0.6.0, GitHub completed the Windows job while the Mac runner stayed queued. The Apple silicon package was built separately from the same source in an isolated Mac directory, with sync configuration unset. The automated publication job was cancelled to avoid creating a duplicate release.

If the same queue problem recurs, use the workflow’s disk image, signature, architecture and version checks on the Mac. Retrieve the successful Windows artefact from the same commit. Confirm the source matches, stop the waiting job, check that the tag is unused and follow the release step with that exact target commit. Download and verify all three published files.

## Verify and recover

Open each download button in the public README. Check all three downloads against the release checksums. Test the shortcut and reopen a saved calculation on each platform before recommending an upgrade. Check the web link separately.

If a job fails, inspect the failed step before retrying. Never move a published tag. If an installer has a regression, point the buttons at a known good version or direct users to the web app until a new patch is ready.
