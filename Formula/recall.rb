class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.6.0/recall-0.6.0-macos-arm64.tar.gz"
  sha256 "e86dda9b5a832e57741dc62de96055e8419037e2f3d069c906f19daa44ce9bfd"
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
      url "https://github.com/uinaf/recall/releases/download/v0.6.0/recall-0.6.0-linux-arm64.tar.gz"
      sha256 "5685b484d6f5e005177c0e322703cab25d85cd62f14f9b51fe54abe5f7d18b6f"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.6.0/recall-0.6.0-linux-x64.tar.gz"
      sha256 "a0db6c0cd95287b811ae916e03b644cda07a840f93b6ed1a7081416cd2cf472f"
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
