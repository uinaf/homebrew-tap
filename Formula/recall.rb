class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.7.5/recall-0.7.5-macos-arm64.tar.gz"
  sha256 "12dc20cf8a5bac434e804d6b09609074aee4f0e941ec842c3d54c1d49def8aed"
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
      url "https://github.com/uinaf/recall/releases/download/v0.7.5/recall-0.7.5-linux-arm64.tar.gz"
      sha256 "5e95db0a5c04d91a4fa2d184090ff74796f69bed2c625d8d446c8fc659f70e93"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.7.5/recall-0.7.5-linux-x64.tar.gz"
      sha256 "f84a311956b650a1bab37efd9ce10e9406b418a0e49ccd9636cb95df29c7f0f7"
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
