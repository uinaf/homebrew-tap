class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.8.0/recall-0.8.0-macos-arm64.tar.gz"
  sha256 "a52d968a1c029c849d55cbb4713714c0a9b8005545b2568ba1c5ecea5fba1bef"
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
      url "https://github.com/uinaf/recall/releases/download/v0.8.0/recall-0.8.0-linux-arm64.tar.gz"
      sha256 "c36e18b006b0c4eb649e83112de3ec3090bbd13677c35490d9bbfc74536bac90"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.8.0/recall-0.8.0-linux-x64.tar.gz"
      sha256 "9f3d6825f95f5f38291f4a3e24e0cd3c14f48a13d0da0172fff4022d4b89f37d"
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
