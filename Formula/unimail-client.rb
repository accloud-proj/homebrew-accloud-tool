class UnimailClient < Formula
  desc "Open-source UniMail client"
  homepage "https://github.com/unimails/unimail-client"
  version "0.3.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/unimails/unimail-client/releases/download/v0.3.0/unimail-client_darwin_arm64.tar.gz"
      sha256 "450ec61f8de2c709058567d699bed2659a36fa14958968fbdd87ad84070215fc"
    else
      url "https://github.com/unimails/unimail-client/releases/download/v0.3.0/unimail-client_darwin_amd64.tar.gz"
      sha256 "773885117633715f904bfff5af90a4fbae933ace32d92de2d52c258e76c722a7"
    end
  end

  def install
    bin.install "unimail-client"
  end

  test do
    assert_path_exists bin/"unimail-client"
  end
end
