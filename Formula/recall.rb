class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.9.1/recall-0.9.1-macos-arm64.tar.gz"
  sha256 "b0fc1abd98977e48e33b864807483c5ccfb795896259f2b0921f7ed3894d173e"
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
      url "https://github.com/uinaf/recall/releases/download/v0.9.1/recall-0.9.1-linux-arm64.tar.gz"
      sha256 "8510bd71271b7dc68d0fef69db572befeed70e297e21bc5ad2c84fc1f8e38227"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.9.1/recall-0.9.1-linux-x64.tar.gz"
      sha256 "81f5ae917d422c0d30de509c75078bbe7bf0cd459ff18ec86a488ac9e7fbbea4"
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
