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
      url "https://github.com/uinaf/recall/releases/download/v0.1.1/recall-0.1.1-macos-arm64.tar.gz"
      sha256 "fc4ebc615402a15d477422867b0056e2acb5b20f72ff989d33020cd3a4af9c22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/recall/releases/download/v0.1.1/recall-0.1.1-linux-arm64.tar.gz"
      sha256 "377790e6997a83012e99692c032673c8d155f5decbb61a772b318f48b918604c"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.1.1/recall-0.1.1-linux-x64.tar.gz"
      sha256 "2e0685c182a87691d46b04ac96fa0d305b267bde71b4404068605f764c0eb7da"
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
