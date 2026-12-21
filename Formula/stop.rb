class Stop < Formula
  desc "Terminal system monitor for Linux and macOS"
  homepage "https://github.com/nijaru/stop"
  version "0.1.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-aarch64-apple-darwin.tar.gz"
      sha256 "0ed1695d3472d67d67b2eb18671fde6b951a147877d9e3f0c9640a753b73bd17"
    else
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-x86_64-apple-darwin.tar.gz"
      sha256 "421e9fb087bfb16abcbf95c2355efab3e6acf9b6c878c4fc99eeb2244bee8048"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c17d7453dd6c09fe8d6ebafd598b1c00d93cce9752bea197b9e3c11a2fc8ca8"
    else
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "558056c542e61b2d762d2d60fd23db5d6ca2a61704cf371f61defbb4c4f334ff"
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
