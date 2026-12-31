class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.9.0/recall-0.9.0-macos-arm64.tar.gz"
  sha256 "a436f61591d6fdff1ed26dc7caef99136d7ee417ffaa774bcd3a16ce2688cf73"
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
      url "https://github.com/uinaf/recall/releases/download/v0.9.0/recall-0.9.0-linux-arm64.tar.gz"
      sha256 "d50e9a62a02033fcfd1a044a70855c787067676069a2a911676a7caf3756d945"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.9.0/recall-0.9.0-linux-x64.tar.gz"
      sha256 "4a07f4231232a623521bd3e34704f61083e2f0895c9bfa495e3f0ceb41e5b7f6"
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
