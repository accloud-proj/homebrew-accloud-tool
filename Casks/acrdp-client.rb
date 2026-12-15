cask "acrdp-client" do
  version "2.2.4"
  name "AcrdpClient"
  desc "Acrdp desktop client"
  homepage "https://pub-store.allcloud.top/acrdp/"

  on_arm do
    url "https://pub-store.allcloud.top/acrdp/v#{version}/acrdp-client_#{version}_macos-arm64.dmg"
    sha256 "fa063fbd1f5f987101815f2eee481917da1fa3cec828e21cb9c5481e2abb0983"
  end

  on_intel do
    url "https://pub-store.allcloud.top/acrdp/v#{version}/acrdp-client_#{version}_macos-x64.dmg"
    sha256 "ec51a4c9e1882ef1a26c357fb145ff648fa0f80fd2416288b8d4e2c18aad224a"
  end

  app "AcrdpClient.app"
end
