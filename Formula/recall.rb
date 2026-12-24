class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.7.2/recall-0.7.2-macos-arm64.tar.gz"
  sha256 "0abbbad2e4921538d7d9a20d504b6742d2bfd5c6febe31a5529f605484c007c3"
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
      url "https://github.com/uinaf/recall/releases/download/v0.7.2/recall-0.7.2-linux-arm64.tar.gz"
      sha256 "b3abbf472a3ad39a20f518a851f63b306e975543ac08899edcf51dcae593e428"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.7.2/recall-0.7.2-linux-x64.tar.gz"
      sha256 "122730c5f36e8cbbef2094e71f4773846714b5a9d58b19a80abd6e9c7cc58a38"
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
