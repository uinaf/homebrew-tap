class GitShip < Formula
  desc "Plan how a change can land on GitHub or GitLab, then watch it"
  homepage "https://github.com/uinaf/git-ship"
  url "https://github.com/uinaf/git-ship/releases/download/v0.4.3/git-ship-0.4.3-macos-arm64.tar.gz"
  sha256 "737b696799317b69bfb2920f15cb1b6ea6648191171a6c32e198d438416f91a7"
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
      url "https://github.com/uinaf/git-ship/releases/download/v0.4.3/git-ship-0.4.3-linux-arm64.tar.gz"
      sha256 "97383920e5c9069f03bbe500100dab4126c91bd8ab523a4e7b784553b4b7554a"
    end
    on_intel do
      url "https://github.com/uinaf/git-ship/releases/download/v0.4.3/git-ship-0.4.3-linux-x86_64.tar.gz"
      sha256 "57a404d73a0bdda1fb94bb3e837fa8af5ebc2a74fb9f9b02e87a0f7eefc5ee74"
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
