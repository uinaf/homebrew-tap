class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.7.0/recall-0.7.0-macos-arm64.tar.gz"
  sha256 "9e3681925c8360f157608ac3752934c9bbe6299d00b079af1c20bfbd9d5c6742"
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
      url "https://github.com/uinaf/recall/releases/download/v0.7.0/recall-0.7.0-linux-arm64.tar.gz"
      sha256 "3676cc49178bb20b626fbbdf7b74855a3ebca4329ca03f34aeb5142709b2c41a"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.7.0/recall-0.7.0-linux-x64.tar.gz"
      sha256 "dafcd192f0c2f5f901e8b2dfe2f378f8f46868682107e79883c1e99a341e1709"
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
