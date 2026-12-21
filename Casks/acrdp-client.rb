cask "acrdp-client" do
  version "2.3.0"
  name "AcrdpClient"
  desc "Acrdp desktop client"
  homepage "https://pub-store.allcloud.top/acrdp/"

  on_arm do
    url "https://github.com/accloud-proj/acrdp-release/releases/download/v2.3.0/acrdp-client_2.3.0_macos-arm64-no-update.dmg"
    sha256 "d8f31be9c485118f4774d8f3beb4970318320514ccaa2b3f6d147f45307164c1"
  end

  on_intel do
    url "https://github.com/accloud-proj/acrdp-release/releases/download/v2.3.0/acrdp-client_2.3.0_macos-x64-no-update.dmg"
    sha256 "f516c73f9f8ce9ee42606e25f6d179cea588e2b581221b1ac77b8091c027b066"
  end

  app "AcrdpClient.app"
end
