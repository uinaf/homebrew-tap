class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.4.0/git-ship-0.4.0-macos-arm64.tar.gz"
  sha256 "63c758dc0c54b2b71f4eafa04698e33d2d421fe9172230c8712ef84f3fffa5eb"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.4.0/git-ship-0.4.0-linux-arm64.tar.gz"
      sha256 "dc7273b6509543073cbea7dfc18e80c357039c8b04340eaa5e250a697c6f907d"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.4.0/git-ship-0.4.0-linux-x86_64.tar.gz"
      sha256 "37ff0cfa938cbf42dfc342a44ff095e33acc58a6c1e142143b6511796d6b0af8"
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
