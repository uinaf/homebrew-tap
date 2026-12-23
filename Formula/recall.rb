class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.4.1/recall-0.4.1-macos-arm64.tar.gz"
  sha256 "ba23e316ca08eba229c09695725e2af0a08d98638cd6c740e558d352f8b38c6b"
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
      url "https://github.com/uinaf/recall/releases/download/v0.4.1/recall-0.4.1-linux-arm64.tar.gz"
      sha256 "3b7b6f71c8271ce5905f3ff30a6ea0f4c8389d285b9f38c9f1dcbe3294317818"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.4.1/recall-0.4.1-linux-x64.tar.gz"
      sha256 "41cfacf8eaf96b81a3900be18c8b708a0f79282670ff93793667965a9b9e3ac3"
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
