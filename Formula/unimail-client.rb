class UnimailClient < Formula
  desc "Open-source UniMail client"
  homepage "https://github.com/unimails/unimail-client"
  version "0.3.1"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/unimails/unimail-client/releases/download/v0.3.1/unimail-client_darwin_arm64.tar.gz"
      sha256 "44e94cccc817c570b58664f779bf390fad9c94e043dbe292e9fa44f6e7d357fc"
    else
      url "https://github.com/unimails/unimail-client/releases/download/v0.3.1/unimail-client_darwin_amd64.tar.gz"
      sha256 "6961317556c5b5b530cfd58252c618e2403e2364570cbbc3e06eb341e037a1ca"
    end
  end

  def install
    bin.install "unimail-client"
  end

  test do
    assert_path_exists bin/"unimail-client"
  end
end
