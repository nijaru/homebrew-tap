class Stop < Formula
  desc "Terminal system monitor for Linux and macOS"
  homepage "https://github.com/nijaru/stop"
  version "0.1.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-aarch64-apple-darwin.tar.gz"
      sha256 "19b9de08b13cddacffaf94c681bc047e31f3176f2f292a126d8e2893f4cf113e"
    else
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-x86_64-apple-darwin.tar.gz"
      sha256 "19cbf449c1fc94c590f7cdb4a2d14376d91a4354b4759c6195372b5a6952dbee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5aff9d540de6f7597ff8af0d9e4c5c68e15f8f7301419ec47c7fc02c185de933"
    else
      url "https://github.com/nijaru/stop/releases/download/v#{version}/stop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf6750b743658e0bd4fea0a72f21671791f68552f83532f47f2b449fb29ad4dd"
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
