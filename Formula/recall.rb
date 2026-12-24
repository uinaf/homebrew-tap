class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.7.4/recall-0.7.4-macos-arm64.tar.gz"
  sha256 "d6f66795c5dc72a30ef3477f006c8a6db0264819b083214243bc235e34256945"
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
      url "https://github.com/uinaf/recall/releases/download/v0.7.4/recall-0.7.4-linux-arm64.tar.gz"
      sha256 "c2718657ac2ec835d69374d2366b8e5bd824fbdf74e3a738daf4d010fd880ef9"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.7.4/recall-0.7.4-linux-x64.tar.gz"
      sha256 "716ec69a7b9cfb72edc6ddb38def939c7df623868e34ca9d84ef74c187c0086c"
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
