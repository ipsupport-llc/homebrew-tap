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
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.81.1/ipsupport-code_v0.81.1_darwin-arm64.tar.gz"
      sha256 "34c1dc2018b4907b04f967780b90bdd1aecafe8540120db65ea6c9f06a6076ed"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.81.1/ipsupport-code_v0.81.1_darwin-amd64.tar.gz"
      sha256 "649d8bea68a1ee7ea70dac9fb520f2b10f153a4d2676feaff75393f9c4a47123"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.81.1/ipsupport-code_v0.81.1_linux-arm64.tar.gz"
      sha256 "0b2ba856a445c26b1889377e4b0dbecb1f2673bb7dcaffc9670212f51ff0d75a"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.81.1/ipsupport-code_v0.81.1_linux-amd64.tar.gz"
      sha256 "a482e49774c50260a215653f4f1698903a5b152ef055b530fcdc440e796f74be"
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
