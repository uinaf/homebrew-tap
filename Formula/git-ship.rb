class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.4.1/git-ship-0.4.1-macos-arm64.tar.gz"
  sha256 "4e8afd9cb15db75fc023f3baf55fc02e2f54c47e0a160c5f5d4a3dda60118572"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.4.1/git-ship-0.4.1-linux-arm64.tar.gz"
      sha256 "11922facbd97ccf2699b99a1ee455f1cc5f9360a03bb721fd1125b5f943aa7e6"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.4.1/git-ship-0.4.1-linux-x86_64.tar.gz"
      sha256 "b436b91e0f4064afcedc61b3cb264556c628059ea95a760996891c1d585feba1"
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
