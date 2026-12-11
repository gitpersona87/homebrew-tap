# homebrew-tap

Homebrew tap for [GitPersona](https://gitpersona.dev) tools.

## Install the CLI

```bash
brew install gitpersona87/tap/gitpersona
```

or:

```bash
brew tap gitpersona87/tap
brew install gitpersona
```

Then:

```bash
gitpersona --version
```

## Install the desktop app (macOS)

```bash
brew install --cask gitpersona87/tap/gitpersona-app
```

The app updates itself; `brew upgrade` leaves it alone.

## Platforms

| Package | Platforms |
|---|---|
| `gitpersona` (CLI) | macOS (Apple Silicon), Linux (x86_64, arm64) |
| `gitpersona-app` (desktop) | macOS (Apple Silicon) |

macOS Intel is not yet published. Windows users install via
[Scoop](https://scoop.sh), [Chocolatey](https://chocolatey.org)
(`choco install gitpersona` / `choco install gitpersona-cli`) or npm
(`npm i -g @gitpersona/cli`).
