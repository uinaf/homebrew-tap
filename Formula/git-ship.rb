class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uinaf/git-ship/releases/download/v0.1.0/git-ship-0.1.0-macos-arm64.tar.gz"
      sha256 "3742867f808b398dd4baac618552587fabcff1e90dfc352ce841cebb51aee3ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/git-ship/releases/download/v0.1.0/git-ship-0.1.0-linux-arm64.tar.gz"
      sha256 "6e46531ec1ecd82ef27ed2154d1f43faaf96990e1079bbcc5904e005f61d4975"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.1.0/git-ship-0.1.0-linux-x86_64.tar.gz"
      sha256 "a2a47823c1f7cab741673ee52d7ab71b4f8184aa83ec578225a4f3652dae5bff"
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
