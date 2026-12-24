class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.3.0/git-ship-0.3.0-macos-arm64.tar.gz"
  sha256 "93b4b97c6de412695462fffbf24cc132d3dfaa89adbb83de32409f9dd93ed736"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.3.0/git-ship-0.3.0-linux-arm64.tar.gz"
      sha256 "f9fb09bd995d577d7943c8f7806926157f93714ff4744d740154279bda81d1a7"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.3.0/git-ship-0.3.0-linux-x86_64.tar.gz"
      sha256 "4a84efa7c9ec82868066633e47026b02d71c570481744519438d8480dc35b321"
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
