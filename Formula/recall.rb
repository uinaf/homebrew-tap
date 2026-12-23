class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.6.1/recall-0.6.1-macos-arm64.tar.gz"
  sha256 "04e914359fa7bf8cf9243714a4f5ebb9f25bd9a09fe8bcd6d060b7d2c5aff12e"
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
      url "https://github.com/uinaf/recall/releases/download/v0.6.1/recall-0.6.1-linux-arm64.tar.gz"
      sha256 "5704b64516b792a4785ed38ae866c9711ab8f0edf2c712538c4d25496b83a812"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.6.1/recall-0.6.1-linux-x64.tar.gz"
      sha256 "5707311bddd7498062042a12ecc8bbc265251ca0c1543673f9fd57444a0f50ac"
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
