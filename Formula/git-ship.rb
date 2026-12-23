class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.1.1/git-ship-0.1.1-macos-arm64.tar.gz"
  sha256 "f918ae03d6baf0bfb1d2b4e4ba150c278cc5c064f6fc47a32ae928631b858c47"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.1.1/git-ship-0.1.1-linux-arm64.tar.gz"
      sha256 "c8bd2ace52373124ac84f0c6266b1dd5915c7fb1204c0c8ee6f1e52b7c8e2e70"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.1.1/git-ship-0.1.1-linux-x86_64.tar.gz"
      sha256 "c3d8598b70facff03959a7c4fc23bd42fda8b659bc17486eac445b0b7a9d6008"
    end
  end

  def install
    bin.install "git-ship"
    man1.install "git-ship.1"
  end

  test do
    assert_equal "git-ship #{version}\n", shell_output("#{bin}/git-ship version")
    assert_path_exists man1/"git-ship.1"
  end
end
