class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.9.2/recall-0.9.2-macos-arm64.tar.gz"
  sha256 "29875a10a5ecae7ccf1f1f380b811167569e8ff803339db9eb6e00e6165e28ee"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/recall/releases/download/v0.9.2/recall-0.9.2-linux-arm64.tar.gz"
      sha256 "98bb5eb6416215cd584b2f734bd6e48593de3580818b0e41091fe3fced3b8efe"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.9.2/recall-0.9.2-linux-x64.tar.gz"
      sha256 "092d2f2e36b55e908d27992940621886bd7ba25cf105c6d502a546720d343fa1"
    end
  end

  def install
    bin.install "recall"
    prefix.install "NOTICE"
  end

  test do
    assert_match "recall #{version} ", shell_output("#{bin}/recall --version")
    assert_match '"index":"missing"', shell_output("RECALL_HOME=#{testpath}/index #{bin}/recall doctor")
  end
end
