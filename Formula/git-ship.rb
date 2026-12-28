class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.4.2/git-ship-0.4.2-macos-arm64.tar.gz"
  sha256 "b78ca8be4e48c9e9bd126e148ebf60430584bb09c43feda345766967120d86f1"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.4.2/git-ship-0.4.2-linux-arm64.tar.gz"
      sha256 "aab682c8a6c12436ea2ac3d450b38920ebdab9869ed4df26c07f660e94f8c05f"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.4.2/git-ship-0.4.2-linux-x86_64.tar.gz"
      sha256 "889d1f5257efcffc7389e28a20561a13a71c55ab15ea58c53a12ba2953fafa17"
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
