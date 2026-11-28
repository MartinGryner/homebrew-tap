# Diff Anything Homebrew tap

Install the free command-line helper for the Mac App Store version of
[Diff Anything](https://martingruner.com/projects/diffanything.html):

```sh
brew tap martingryner/tap
brew trust --cask martingryner/tap/diff-anything-cli
brew install --cask martingryner/tap/diff-anything-cli
diff-anything --version
```

This cask requires Homebrew 7 or later. Run `brew update` first if `brew trust`
is unavailable. The trust step allows Homebrew to load only this third-party cask.

The cask downloads the developer's signed, notarized universal installer. It
supports Apple silicon and Intel on macOS 13 or later and asks for an
administrator password. The command is installed as
`/usr/local/bin/diff-anything`, pointing to
`/usr/local/lib/diff-anything/diff-anything`.

The helper's free command line supports text, JSON and notebook comparisons,
10 a day. Install Diff Anything 1.8.1 or later from the Mac App Store for GUI
integration. To use purchased Pro features, buy or restore Pro in the app and
open it once under the same macOS user. The helper verifies that purchase offline.

```sh
diff-anything --pro-status
which -a diff-anything
brew upgrade --cask martingryner/tap/diff-anything-cli
brew uninstall --cask diff-anything-cli
```

An existing manual installation of this helper is upgraded in place. The cask
refuses to overwrite another program at `/usr/local/bin/diff-anything`. A command
earlier on your PATH, including `/opt/homebrew/bin/diff-anything`, takes precedence;
check `which -a diff-anything` if the wrong version runs. Use Homebrew to uninstall
a Homebrew-managed installation. Uninstalling leaves the store app, purchase
record and user settings intact.

See the [helper guide](https://martingruner.com/diff-anything-command-line.html)
for Terminal comparisons and Git setup.

## Maintainers

Publish the same `.pkg` produced by `tools/build-command-line-helper.sh` in the
Diff Anything source repository. After notarization and stapling, update the cask
version and SHA-256 to match the exact public download. Do not use an unsigned
package, rebuild the helper from source in Homebrew, or replace its Developer ID
signature: it shares the app's purchase record and sessions through its signed
app-group identity.

Before updating this tap, run `brew style`, `brew audit --cask --online`, and
`brew fetch --cask`, then check installation, reinstallation and uninstallation.
The cask definition is maintained in `tools/homebrew/` in the product repository
and published here without the private product source.
