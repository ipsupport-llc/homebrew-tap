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
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.79.0/ipsupport-code_v0.79.0_darwin-arm64.tar.gz"
      sha256 "c56c6023f8a7f3192875f1387c3a732cf58ed1aa5b6e5afd06e28ef83d159374"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.79.0/ipsupport-code_v0.79.0_darwin-amd64.tar.gz"
      sha256 "b2f2f5076ffb1ae42c24702a03b663856a6ea709a5d27ae9e3bb205d570b632a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.79.0/ipsupport-code_v0.79.0_linux-arm64.tar.gz"
      sha256 "776a98d9149c7a460c864c6ca43b4138ef641f2593c5e7ea5baa6bb87b84e700"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.79.0/ipsupport-code_v0.79.0_linux-amd64.tar.gz"
      sha256 "5663a823dc35b576fcf6b2ccbb4bc17cd04ddc48b50bf8255f0b52b4e6027678"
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
