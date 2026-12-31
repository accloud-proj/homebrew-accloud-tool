cask "acrdp-client" do
  version "2.4.0"
  name "AcrdpClient"
  desc "Acrdp desktop client"
  homepage "https://pub-store.allcloud.top/acrdp/"

  on_arm do
    url "https://github.com/accloud-proj/acrdp-release/releases/download/v2.4.0/acrdp-client_2.4.0_macos-arm64-no-update.dmg"
    sha256 "765c6fbc09d0686cd8ae3b5bc0439b996a5428b1b9d23d8d8bf81445b6f6c347"
  end

  on_intel do
    url "https://github.com/accloud-proj/acrdp-release/releases/download/v2.4.0/acrdp-client_2.4.0_macos-x64-no-update.dmg"
    sha256 "b912d0f225916401ff9b12010f7f88078758256c07b9fffe12f8d89849483a4d"
  end

  app "AcrdpClient.app"
end
