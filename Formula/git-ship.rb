class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.1.2/git-ship-0.1.2-macos-arm64.tar.gz"
  sha256 "4cf839aeae70ad8e20bae0390d58fd8481f92dd9811ded7d9cd5ca84b4332e4f"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.1.2/git-ship-0.1.2-linux-arm64.tar.gz"
      sha256 "eb36f25dd23d130d0d95abd2cf6d5f2478e13245fa7dc989abe2184f6f81e59e"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.1.2/git-ship-0.1.2-linux-x86_64.tar.gz"
      sha256 "43068e90ce768fc38a9f4d0edf4f967962b2bb7bb063440ae1f250e6ca6cfd9d"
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
