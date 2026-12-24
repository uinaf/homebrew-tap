class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.7.3/recall-0.7.3-macos-arm64.tar.gz"
  sha256 "eeadcbb53280470a23de13c77dd0452f9243e89fa7d776c8cd896874244d686b"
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
      url "https://github.com/uinaf/recall/releases/download/v0.7.3/recall-0.7.3-linux-arm64.tar.gz"
      sha256 "29bc41d205a7725d611f28b0b46111c50a97c6033804af2253030d3fa174b5a2"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.7.3/recall-0.7.3-linux-x64.tar.gz"
      sha256 "4aea055a5e41fd663c0873cd30fd7ee4b3dfcd1525778a4cbe0878f21cb1dfa7"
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
