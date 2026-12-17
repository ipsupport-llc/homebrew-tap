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
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.78.0/ipsupport-code_v0.78.0_darwin-arm64.tar.gz"
      sha256 "a8b40ad2d4c659c5be8f01b793b3ab76d210d14ca920884a81dad24d4666bf90"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.78.0/ipsupport-code_v0.78.0_darwin-amd64.tar.gz"
      sha256 "2c63f19dc1ac9e5e0b486065412de5119e43a321387d95b37294fc928464d355"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.78.0/ipsupport-code_v0.78.0_linux-arm64.tar.gz"
      sha256 "84a43be9118a56e7d49382b5e64e1de700055158e253a0a399c115eff8a883da"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.78.0/ipsupport-code_v0.78.0_linux-amd64.tar.gz"
      sha256 "05d2476e275292ceb13e5d63ec9a27ca131d942215fbdad63dce316bc2eb18c5"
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
