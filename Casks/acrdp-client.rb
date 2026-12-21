cask "acrdp-client" do
  version "2.3.1"
  name "AcrdpClient"
  desc "Acrdp desktop client"
  homepage "https://pub-store.allcloud.top/acrdp/"

  on_arm do
    url "https://github.com/accloud-proj/acrdp-release/releases/download/v2.3.1/acrdp-client_2.3.1_macos-arm64-no-update.dmg"
    sha256 "72a91e5bd7ea77e433ae72a961cbc93823751e1ff21b86010e051c8b21d25fde"
  end

  on_intel do
    url "https://github.com/accloud-proj/acrdp-release/releases/download/v2.3.1/acrdp-client_2.3.1_macos-x64-no-update.dmg"
    sha256 "58f2bb3205d0a2d953526f35b14edf79edecaa1da3082c19d356d6f3ef9b7ee3"
  end

  app "AcrdpClient.app"
end
