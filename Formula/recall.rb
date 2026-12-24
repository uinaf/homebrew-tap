class Recall < Formula
  desc "Find and cite local coding conversations"
  homepage "https://github.com/uinaf/recall"
  url "https://github.com/uinaf/recall/releases/download/v0.7.1/recall-0.7.1-macos-arm64.tar.gz"
  sha256 "d906964dc6853ff477873e1b1d9154cc413e326c64b0843525561c52f6d775c3"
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
      url "https://github.com/uinaf/recall/releases/download/v0.7.1/recall-0.7.1-linux-arm64.tar.gz"
      sha256 "20c518c58edcc2fd0df331be326f1e430a522e500d127284347a9fe61e910c61"
    end
    on_intel do
      url "https://github.com/uinaf/recall/releases/download/v0.7.1/recall-0.7.1-linux-x64.tar.gz"
      sha256 "18ce6c5c52093e8875779f22368332178bab7edebbf6b1b7037b05c978cb9372"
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
