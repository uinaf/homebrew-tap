class GitShip < Formula
  desc "A Plan how a change can land on GitHub or GitLab, then watch it."
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.4.4/git-ship-0.4.4-macos-arm64.tar.gz"
  sha256 "9d73ea6978bb86e77250ed9db57b50f73b9dfc9edbe45bb2ff3d5bd52a817abd"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.4.4/git-ship-0.4.4-linux-arm64.tar.gz"
      sha256 "5549f517470f92851c51dd162e05f84b94716825634148362189bbbb9024360c"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.4.4/git-ship-0.4.4-linux-x86_64.tar.gz"
      sha256 "fa6ba7ee215ac64c1e5bb2ac22a8676b7c456566ea46cb906ed594a0fc9a25e2"
    end
  end

  def install
    bin.install "git-ship"
    man1.install "git-ship.1"
  end

  test do
    assert_equal "git-ship #{version}\n", shell_output("#{bin}/git-ship version")
    ENV.prepend_path "PATH", bin
    assert_equal "git-ship #{version}\n", shell_output("git ship version")
    assert_path_exists man1/"git-ship.1"
  end
end
