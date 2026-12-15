# Accloud Homebrew Tap

This repository is the Homebrew tap for Accloud products on macOS. It currently provides the following packages:

| Product | Package | Type | Version | Supported architectures |
| --- | --- | --- | --- | --- |
| UniMail Client | `unimail-client` | Formula | `0.3.0` | Apple Silicon (`arm64`), Intel (`amd64`) |
| AcrdpClient | `acrdp-client` | Cask | `2.2.4` | Apple Silicon (`arm64`), Intel (`x64`) |

New Accloud products can be added to this tap as they become available. Command-line tools are typically packaged as Formulae in `Formula/`, while desktop apps are packaged as Casks in `Casks/`.

## Installation

Add the tap once, then install either or both products:

```sh
brew tap allcloud-proj/accloud-tool
brew install unimail-client
brew install --cask acrdp-client
```

Homebrew maps a repository named `homebrew-example` under the `my-org` account to the tap name `my-org/example`; the `homebrew-` prefix is omitted in the tap command.

## Upgrade

```sh
brew update
brew upgrade unimail-client
brew upgrade --cask acrdp-client
```

## Uninstall

```sh
brew uninstall unimail-client
brew uninstall --cask acrdp-client
```

To remove the tap after uninstalling its packages:

```sh
brew untap allcloud-proj/accloud-tool
```

## Package details

### UniMail Client

The [Formula](Formula/unimail-client.rb) downloads the `v0.3.0` release from [the upstream repository](https://github.com/unimails/unimail-client) and selects the archive for the local CPU architecture. Release checksums are provided alongside the archives:

- `unimail-client_darwin_arm64.tar.gz.sha256`
- `unimail-client_darwin_amd64.tar.gz.sha256`

### AcrdpClient

The [Cask](Casks/acrdp-client.rb) installs the `2.2.4` desktop app and selects the disk image for the local CPU architecture:

- Apple Silicon: `acrdp-client_2.2.4_macos-arm64.dmg`
- Intel: `acrdp-client_2.2.4_macos-x64.dmg`

Each download is verified using its SHA-256 checksum.

## Local testing

Validate the UniMail formula and AcrdpClient cask from this repository:

```sh
ruby -c Formula/unimail-client.rb
brew install --formula ./Formula/unimail-client.rb
brew test unimail-client
brew audit --cask ./Casks/acrdp-client.rb
```

## Updating packages

When a product releases a new version, update its package definition in `Formula/` or `Casks/`, including the version, download URLs, and verified checksums. Then run the applicable local validation commands above and update the product catalog in this README.

## License

This tap is distributed under the BSD 3-Clause License. See [LICENSE](LICENSE).
