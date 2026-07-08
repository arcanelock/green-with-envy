# GreenWithEnvy (GWE) Flatpak Configuration

Community-maintained fork of [GreenWithEnvy](https://github.com/arcanelock/green-with-envy).

## App ID

`io.github.arcanelock.gwe`

## Local build

From the repository root:

```bash
./build.sh --flatpak-local --flatpak-install
flatpak run io.github.arcanelock.gwe --debug
```

Or use the convenience script:

```bash
./flatpak_run.sh
```

## Remote manifest build

Build from the committed manifest (uses the GitHub source URL and pinned commit):

```bash
./build.sh --flatpak-remote --flatpak-install
```

## Updating pip dependencies

After changing `requirements.txt`:

```bash
cd flatpak
./refresh-pip-dependencies.sh
```

## Flathub

This directory is vendored in the main repository. To publish on Flathub, submit a new app
with App ID `io.github.arcanelock.gwe` following the
[Flathub submission guidelines](https://docs.flathub.org/docs/for-app-authors/submission/).

**License:** Same as the main GWE project (GPL-3.0-or-later).
