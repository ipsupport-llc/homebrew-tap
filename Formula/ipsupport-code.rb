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
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.81.0/ipsupport-code_v0.81.0_darwin-arm64.tar.gz"
      sha256 "930437e7b8b5b77a72d156e9b3677fb7be481434701ce931fc6ae5cc289b7e00"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.81.0/ipsupport-code_v0.81.0_darwin-amd64.tar.gz"
      sha256 "4d4e67e8df6adb6fc7da40639dbbe8e0254c84bb215d05abcb52843108b98497"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.81.0/ipsupport-code_v0.81.0_linux-arm64.tar.gz"
      sha256 "69653b0f16ed88c8baafe7cc4139b93a92de46b063cb6cb9965bc4dfb3c37e19"
    end
    on_intel do
      url "https://github.com/ipsupport-llc/ipsupport-code/releases/download/v0.81.0/ipsupport-code_v0.81.0_linux-amd64.tar.gz"
      sha256 "06b90ff9c4c09d8e712eeb2333337f73f33d37107d3dd6deffab9d940291fe2c"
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
