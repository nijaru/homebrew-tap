class Stop < Formula
  desc "Terminal system monitor for Linux and macOS"
  homepage "https://github.com/nijaru/stop"
  version "0.1.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-aarch64-apple-darwin.tar.gz"
      sha256 "dd00f8267d768d6be49f4de4f305059f4e8ff81fde1d73c85300dea44ce86076"
    else
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-x86_64-apple-darwin.tar.gz"
      sha256 "fc5fcbb0a64bba983e3cfe583c16f600be7d85d3f62f81f5f3631e3e654c2eb8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0303c3a03b3dd6a9547bca9142ae45b5365b0e9a425084aa047340934331759"
    else
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c572a80929a121ea124a89e2d829c1365ab72c8f966e9a9c1322ce8a352c0cf"
    end
  end

  def install
    bin.install "stop"
  end

  test do
    assert_equal "stop #{version}", shell_output("#{bin}/stop --version").strip
    assert_match "--help", shell_output("#{bin}/stop --help")
  end
end
