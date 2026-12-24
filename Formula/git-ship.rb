class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.3.1/git-ship-0.3.1-macos-arm64.tar.gz"
  sha256 "305213f3462ee5aec964414caf5ecc9a19524e40dcd3202f79d96be9eacc9013"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.3.1/git-ship-0.3.1-linux-arm64.tar.gz"
      sha256 "95310c691c874d1dc43cc0ec88ae990a47a7118faa813a19f45c633c5bfe770c"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.3.1/git-ship-0.3.1-linux-x86_64.tar.gz"
      sha256 "0b6df36a3b885b4b4ddd0c92ac6e66dc96d2674ca5a0339e5ea5f0b078eb086e"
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
