# Releasing

App ID: `io.github.arcanelock.gwe`  
Repository: https://github.com/arcanelock/green-with-envy

## Prepare the release

1. Bump `APP_VERSION` in `gwe/conf.py` using Major.Minor.Patch.
2. Add a `<release>` entry to `data/io.github.arcanelock.gwe.appdata.xml` for the new version.
3. If `requirements.txt` changed, regenerate Flatpak pip dependencies:
   ```bash
   cd flatpak && ./refresh-pip-dependencies.sh && cd ..
   ```
4. Run `./build.sh` to regenerate `CHANGELOG.md` from the appdata file.
5. Validate appdata:
   ```bash
   flatpak run --env=G_DEBUG=fatal-criticals org.freedesktop.appstream-glib validate data/io.github.arcanelock.gwe.appdata.xml
   ```
6. Update `README.md` if install or usage instructions changed.
7. Commit the release prep:
   ```bash
   git commit -am "Prepare for release X.Y.Z"
   ```
   (replace `X.Y.Z` with the version from step 1)

## Test

### Source build

```bash
./build.sh
gwe --debug
```

### Flatpak build

```bash
flatpak uninstall io.github.arcanelock.gwe --assumeyes
./build.sh --flatpak-local --flatpak-install --flatpak-bundle
flatpak run io.github.arcanelock.gwe --debug
```

The bundle is written to `build/output/io.github.arcanelock.gwe.flatpak`.

## Tag and publish on GitHub

1. Create a signed tag:
   ```bash
   git tag -s X.Y.Z
   ```
2. Update the pinned commit (and tag/branch if needed) in `flatpak/io.github.arcanelock.gwe.json`:
   ```bash
   git rev-parse HEAD
   ```
3. Commit the manifest update, then push branch and tag:
   ```bash
   git commit -am "Release X.Y.Z"
   git push --follow-tags
   ```
4. On GitHub, open **Releases → Draft a new release** for tag `X.Y.Z`.
   - Paste the changelog for that version (from `CHANGELOG.md` or the appdata `<release>` entry).
   - Attach `build/output/io.github.arcanelock.gwe.flatpak` if you built one.

## Flathub (optional)

This fork is not yet published on Flathub. When ready:

1. Create a Flathub submission repository for `io.github.arcanelock.gwe`.
2. Point its manifest at the release tag and commit SHA.
3. Open a PR against [flathub/flathub](https://github.com/flathub/flathub) following the
   [submission guidelines](https://docs.flathub.org/docs/for-app-authors/submission/).

Until then, distribute via GitHub Releases and/or local Flatpak builds.
