class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.9.3/recall-0.9.3-macos-arm64.tar.gz"
  sha256 "5bdcb7b743aa05cab2a976b38799c2146b392fa8f24b80988bf2fa2e4f034fcb"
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
      url "https://github.com/uinaf/recall/releases/download/v0.9.3/recall-0.9.3-linux-arm64.tar.gz"
      sha256 "76f04000f84c4273bc528875cf196b36dfa6ce8da790b54dc18976efedfc2f4c"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.9.3/recall-0.9.3-linux-x64.tar.gz"
      sha256 "eea2a75ae1f4768f85dbad69ce093f77a647c62a03f2fb9bfe0f3ffd191e9936"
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
