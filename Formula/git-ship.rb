class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.1.3/git-ship-0.1.3-macos-arm64.tar.gz"
  sha256 "96b294d70171f48fbb2d5cd0cdaf786463e9c3e942f4785b1ef002958e4bf6bc"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.1.3/git-ship-0.1.3-linux-arm64.tar.gz"
      sha256 "698e900eeebe8e0b947b2aa7ed1b9144a46dfd19497a548d46f6510154901580"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.1.3/git-ship-0.1.3-linux-x86_64.tar.gz"
      sha256 "4b2fcb713d41608054c5c69d443b1b6b52c918d43c115c4c9dd43cf33115178f"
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
