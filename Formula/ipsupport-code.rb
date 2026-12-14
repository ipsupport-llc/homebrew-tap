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
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.77.0/ipsupport-code_v0.77.0_darwin-arm64.tar.gz"
      sha256 "400773f43303ef87302dd9df2685fb349f1ddc260771cccfe18c82892fea9cb9"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.77.0/ipsupport-code_v0.77.0_darwin-amd64.tar.gz"
      sha256 "ae0a3e6f4b10fd42fb5eb0cff3a6ea35f06c62757dc2e4d7cdbab4533fcd57d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.77.0/ipsupport-code_v0.77.0_linux-arm64.tar.gz"
      sha256 "2b37defaaa5a021578ee4bf9826a819d69f2585945bf4f07116a3d9fbac3261e"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.77.0/ipsupport-code_v0.77.0_linux-amd64.tar.gz"
      sha256 "26ce82d94e188da1f8335ca893e0c288e3c2544ebb084116d839369c59d853b6"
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
