class Stop < Formula
  desc "Terminal system monitor for Linux and macOS"
  homepage "https://github.com/nijaru/stop"
  version "0.1.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-aarch64-apple-darwin.tar.gz"
      sha256 "aadd89d8df09f2cea65b984de0dca0bcbcfee0e43adce72f67caedb9ac88899c"
    else
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-x86_64-apple-darwin.tar.gz"
      sha256 "eee0ed2b73d9ff0430a693e000ec09f97ed3e424459fc337252c9dff214fa236"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58d9765b9dfa782ef7da191a1c199e2e353580547d21ee8f5baa653514a207e5"
    else
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "669eef7cfe5754b8382e8385f655c0b66ea9fc701c363cefcc738307cb0ed980"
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
