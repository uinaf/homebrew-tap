class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uinaf/recall/releases/download/v0.1.2/recall-0.1.2-macos-arm64.tar.gz"
      sha256 "970b73b84b096dec9acedd5b1b26e78a48cd47bfb5f6f055e6e3a9fee4c60423"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/recall/releases/download/v0.1.2/recall-0.1.2-linux-arm64.tar.gz"
      sha256 "1a4be1d764e8503466fc6712d34af78e991606c2c54a4561fe5250ef16934c8c"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.1.2/recall-0.1.2-linux-x64.tar.gz"
      sha256 "e42b1fb58f58aeef6df77c2f45e0ee863a2d0bb875534dc0f971d3623c79696e"
    end
  end

  def install
    bin.install "recall"
    prefix.install "NOTICE"
  end

  test do
    assert_match "recall #{version} ", shell_output("#{bin}/recall --version")
    assert_match '"index":"missing"', shell_output("RECALL_HOME=#{testpath}/index #{bin}/recall doctor")
  end
end
