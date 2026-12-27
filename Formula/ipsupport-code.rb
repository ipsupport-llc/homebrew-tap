class IpsupportCode < Formula
  desc "Terminal coding agent for local and cloud models"
  homepage "https://github.com/ipsupport-llc/ipsupport-code"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.80.0/ipsupport-code_v0.80.0_darwin-arm64.tar.gz"
      sha256 "604952edf58399d99d9d06314af09b642fa555f44b798f8e5eed674a26bb9c71"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.80.0/ipsupport-code_v0.80.0_darwin-amd64.tar.gz"
      sha256 "4bd8ac74f937c164aac804bee9a749eb929df2714ed83eff2de764ec8f0debcc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.80.0/ipsupport-code_v0.80.0_linux-arm64.tar.gz"
      sha256 "e06065c73895d06c1d0f0233456522dbb60783c472c8b0f7504bdf3e04e2d4b1"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.80.0/ipsupport-code_v0.80.0_linux-amd64.tar.gz"
      sha256 "c835f55c07b5d20b0387faedfcf7c3dc30e48c65977de6eedab0145316c29f60"
    end
  end

  def install
    bin.install "ipsupport-code"
    bin.install_symlink "ipsupport-code" => "ipco"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ipsupport-code -version")
    assert_match version.to_s, shell_output("#{bin}/ipco -version")
  end
end
