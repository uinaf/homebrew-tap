class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.4.0/recall-0.4.0-macos-arm64.tar.gz"
  sha256 "067232887c0ec86160448331420f37c0e956a9a95a916b5f384a0af8016686b5"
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
      url "https://github.com/uinaf/recall/releases/download/v0.4.0/recall-0.4.0-linux-arm64.tar.gz"
      sha256 "6186bb65d8128534a5dc250cb30df464e6f7536f341704a2dac3f682ccb88ec4"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.4.0/recall-0.4.0-linux-x64.tar.gz"
      sha256 "462ac91d5a9c6465b21f11212add2c747a8c69d61805cf40c5c8d42366a1b711"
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
