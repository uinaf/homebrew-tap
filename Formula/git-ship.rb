class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.2.0/git-ship-0.2.0-macos-arm64.tar.gz"
  sha256 "cad1a0b81e1ba6ed836bcd6f507169ae609e9e8024833e8abf8cbf805503f5af"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.2.0/git-ship-0.2.0-linux-arm64.tar.gz"
      sha256 "f9e0085f22062c6f12dcb8579467402592eb8490940bd40601fce6d33ed51bf2"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.2.0/git-ship-0.2.0-linux-x86_64.tar.gz"
      sha256 "b913a20f65fb30df7dae01604682e1d84d17d4a91fb9b88f667317dcd630bf18"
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
