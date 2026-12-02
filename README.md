# homebrew-tap

Personal Homebrew formulae by [@astroz](https://github.com/astroz).

```sh
brew tap astroz/tap
```

## Formulae

| Formula | What it is |
| --- | --- |
| [`herdr-core`](https://herdr.dev/core/) | Terminal runtime for coding agents (`hc`) |

### herdr-core

```sh
brew install herdr-core
hc --version      # hc 0.1.23
hc server start
```

`herdr-core` and `hc` are the same binary; `hc` is the short name.

Don't run `hc update` on a Homebrew install. `hc` reads its own path, sees
`/Cellar/`, and refuses with `brew upgrade herdr-core` — that's intended.
Upgrade through Homebrew:

```sh
brew upgrade herdr-core
brew services restart herdr-core   # if you run it as a service
```

On macOS the whole `Herdr Core.app` bundle is installed, not a bare binary.
macOS ties privacy permissions (camera, microphone, disk access) to the
bundle's Developer ID signature, so they survive upgrades. A bare executable
would lose them on every version bump.

If you used the official installer before, remove it first so the two don't
fight over the same name:

```sh
hc server stop
rm ~/.local/bin/hc ~/.local/bin/herdr-core
rm -rf ~/.local/share/herdr-core ~/.local/state/herdr-core
```

Runtime state (`~/.local/state/herdr-core`) is not a Homebrew prefix, so
`brew uninstall` leaves it behind. Delete it by hand for a clean removal.

## Staying up to date

`.github/workflows/autobump.yml` runs daily, polls each formula's `livecheck`
(taken from `brew livecheck`), and opens a PR with the new version and
checksums. Merge the PR to release.

`.github/workflows/test.yml` runs `brew style` and installs every formula on
both macOS runners on each push and PR.

## Adding a formula

Drop it in `Formula/<name>.rb`, give it a `livecheck` block so autobump can
see it, and add a row to the table above. That's it — CI picks it up.
