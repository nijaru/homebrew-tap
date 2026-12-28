class Stop < Formula
  desc "Terminal system monitor for Linux and macOS"
  homepage "https://github.com/nijaru/stop"
  version "0.1.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-aarch64-apple-darwin.tar.gz"
      sha256 "66116cf05e0b06839d91935d313fa64acadd18e6bf49b4c4cd4fc6bb3cdc1eec"
    else
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-x86_64-apple-darwin.tar.gz"
      sha256 "5dd1b5f1ecc6d323a6552a18dd81353f34fff4a1694089c0d82bc7316cbfe9b4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9df5b2a0d6235663f1f539184fe22226f3281af939d2d43e88e6dc3176bc18d4"
    else
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e7dde7e5e0ba16dddf577f829b28d6821a2a3eb38ee2ed55966adeba91c0e13"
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
