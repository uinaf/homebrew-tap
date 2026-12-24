class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.2.1/git-ship-0.2.1-macos-arm64.tar.gz"
  sha256 "4a4b150ad4c2cf87a54248744e810f50d3787dd7c0192d4eec0e6d4a7b4f0b5e"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.2.1/git-ship-0.2.1-linux-arm64.tar.gz"
      sha256 "f70f9a2fabd89619778da71e950ee31e9ebd66863e28bf689a9c5e20f1798d4e"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.2.1/git-ship-0.2.1-linux-x86_64.tar.gz"
      sha256 "10d8ffe45f57cfb4cbf8a58e2ce0ea596c52beef90b298a1ff1c63887adf2424"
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
