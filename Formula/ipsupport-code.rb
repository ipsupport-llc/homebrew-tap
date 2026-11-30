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
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.76.0/ipsupport-code_v0.76.0_darwin-arm64.tar.gz"
      sha256 "bf133a5cad91adaf6aeced9ad380840b6742b1bb136fba04fe8c198a9337d34a"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.76.0/ipsupport-code_v0.76.0_darwin-amd64.tar.gz"
      sha256 "e3dc08388647e35dca8e1feb39b3b88176af9876e0c6657776abc983c8b56f04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.76.0/ipsupport-code_v0.76.0_linux-arm64.tar.gz"
      sha256 "7968a7a8f8709a0f39be43b14c6380a9bfba510839e62bd33378e945828fff03"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.76.0/ipsupport-code_v0.76.0_linux-amd64.tar.gz"
      sha256 "23908f98126ece86b4daba6337aec62ea90c22c3cacddbc5b65d46f182ee1dfb"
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
