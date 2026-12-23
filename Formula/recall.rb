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
      url "https://github.com/uinaf/recall/releases/download/v0.2.0/recall-0.2.0-macos-arm64.tar.gz"
      sha256 "7a4428a1a20847a02c3955cd339a60faf2e91a969169ae695ab362e4956bffb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/recall/releases/download/v0.2.0/recall-0.2.0-linux-arm64.tar.gz"
      sha256 "5a1c97edb7feb972f883e776f71aa1b4510183d177b20a53367372b0e829ad80"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.2.0/recall-0.2.0-linux-x64.tar.gz"
      sha256 "3de72e059b9d73aa640e3ab92c7c97a21eaebc6e1248fe876ed844bcc6af5350"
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
