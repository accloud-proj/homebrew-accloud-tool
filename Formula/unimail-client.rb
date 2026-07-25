class UnimailClient < Formula
  desc "Open-source UniMail client"
  homepage "https://github.com/unimails/unimail-client"
  version "0.1.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/unimails/unimail-client/releases/download/v0.1.0/unimail-client_darwin_arm64.tar.gz"
      sha256 "ee73f653b676466ce277b93dd1d1eac7eec8f5d59cffaef9c8fa0f2a11605587"
    else
      url "https://github.com/unimails/unimail-client/releases/download/v0.1.0/unimail-client_darwin_amd64.tar.gz"
      sha256 "96c43b26a7d5afdd760fd4c904003a509f5eefb5505d6622556757f193063552"
    end
  end

  def install
    bin.install "unimail-client"
  end

  test do
    assert_path_exists bin/"unimail-client"
  end
end
