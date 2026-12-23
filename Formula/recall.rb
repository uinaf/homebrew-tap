class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.3.0/recall-0.3.0-macos-arm64.tar.gz"
  sha256 "179214d94c2cba3c78fed7ef7f0dd3f55d9a3448d54040b4c31f0f86b1b7c95b"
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
      url "https://github.com/uinaf/recall/releases/download/v0.3.0/recall-0.3.0-linux-arm64.tar.gz"
      sha256 "3d0e09a71bff64a565cdbb399afb16f521ee38d4cea9fcce1c2ae6a330faf2be"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.3.0/recall-0.3.0-linux-x64.tar.gz"
      sha256 "5bd8f1cef18cab5f20917bdd2a4e0d994de5742b91067ef4fabab62459fb2627"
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
