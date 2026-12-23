class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.5.0/recall-0.5.0-macos-arm64.tar.gz"
  sha256 "1e16101d5f8028c45f04ff6fd615d5592701bc88288e6ab3b49dc1072523e56c"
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
      url "https://github.com/uinaf/recall/releases/download/v0.5.0/recall-0.5.0-linux-arm64.tar.gz"
      sha256 "a5e5c618bbb78b2259d7abcf6cf9cf1e85b82caf4d75e1e07bb3f46c630b94e1"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.5.0/recall-0.5.0-linux-x64.tar.gz"
      sha256 "ca307d46cba1832308ca9ed0ddbf3c96d870ec94abff6d818c07b5b8cdc96d14"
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
