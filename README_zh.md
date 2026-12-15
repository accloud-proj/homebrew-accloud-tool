# Accloud Homebrew Tap

本仓库是 Accloud 系列产品在 macOS 上使用的 Homebrew tap，目前提供以下软件：

| 产品 | 包名 | 类型 | 版本 | 支持架构 |
| --- | --- | --- | --- | --- |
| UniMail Client | `unimail-client` | Formula | `0.3.0` | Apple Silicon (`arm64`)、Intel (`amd64`) |
| AcrdpClient | `acrdp-client` | Cask | `2.2.4` | Apple Silicon (`arm64`)、Intel (`x64`) |

后续有新的 Accloud 产品可用时，也可以继续添加到这个 tap。命令行工具通常放在 `Formula/` 中，以 Formula 形式打包；桌面应用通常放在 `Casks/` 中，以 Cask 形式打包。

## 安装

首次使用时添加 tap，之后可安装其中一个或多个产品：

```sh
brew tap allcloud-proj/accloud-tool
brew install unimail-client
brew install --cask acrdp-client
```

Homebrew 会将 `my-org/homebrew-example` 这样的仓库映射为 `my-org/example`，也就是在 tap 命令中省略仓库名的 `homebrew-` 前缀。

## 升级

```sh
brew update
brew upgrade unimail-client
brew upgrade --cask acrdp-client
```

## 卸载

```sh
brew uninstall unimail-client
brew uninstall --cask acrdp-client
```

卸载所需软件后，如需移除整个 tap：

```sh
brew untap allcloud-proj/accloud-tool
```

## 产品说明

### UniMail Client

[Formula 文件](Formula/unimail-client.rb)会从[上游仓库](https://github.com/unimails/unimail-client)下载 `v0.3.0` 版本，并根据本机 CPU 架构选择对应的归档包。校验值由上游提供的 `.sha256` 文件给出：

- `unimail-client_darwin_arm64.tar.gz.sha256`
- `unimail-client_darwin_amd64.tar.gz.sha256`

### AcrdpClient

[Cask 文件](Casks/acrdp-client.rb)会安装 `2.2.4` 版本的桌面应用，并根据本机 CPU 架构选择对应的安装镜像：

- Apple Silicon：`acrdp-client_2.2.4_macos-arm64.dmg`
- Intel：`acrdp-client_2.2.4_macos-x64.dmg`

下载文件会使用对应的 SHA-256 校验值验证。

## 本地测试

在仓库目录下可以验证 UniMail Formula 和 AcrdpClient Cask：

```sh
ruby -c Formula/unimail-client.rb
brew install --formula ./Formula/unimail-client.rb
brew test unimail-client
brew audit --cask ./Casks/acrdp-client.rb
```

## 更新软件包

产品发布新版本后，在对应的 `Formula/` 或 `Casks/` 定义中更新版本、下载地址和已验证的校验值，然后运行相应的本地验证命令，并同步更新本 README 中的产品目录。

## 许可证

本 tap 使用 BSD 3-Clause License 发布，详见 [LICENSE](LICENSE)。
