class UnimailClient < Formula
  desc "Open-source UniMail client"
  homepage "https://github.com/unimails/unimail-client"
  version "0.2.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/unimails/unimail-client/releases/download/v0.2.0/unimail-client_darwin_arm64.tar.gz"
      sha256 "3c28b2ac83d209afc2bea07fcc159480a8b571d4ef377c6555aa968b0e38c93e"
    else
      url "https://github.com/unimails/unimail-client/releases/download/v0.2.0/unimail-client_darwin_amd64.tar.gz"
      sha256 "68a60141654bccaff983461ca82b905a504f4b30efe0ca547758f5b7f97bd2ca"
    end
  end

  def install
    bin.install "unimail-client"
  end

  test do
    assert_path_exists bin/"unimail-client"
  end
end
