class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uinaf/recall/releases/download/v0.1.0/recall-0.1.0-macos-arm64.tar.gz"
      sha256 "92b55ce19600d45822a54411505cd6954082a01daddcd6ea0a65a64c97b8eb49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/recall/releases/download/v0.1.0/recall-0.1.0-linux-arm64.tar.gz"
      sha256 "71b337728c58f87b0c2fe85cf94d340bebf0728a248aa738200697fd88def2c8"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.1.0/recall-0.1.0-linux-x64.tar.gz"
      sha256 "7868c16eec85e67fac5974767db03a031d694357dde1466149928feed8682c8c"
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
