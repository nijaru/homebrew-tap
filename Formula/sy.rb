class Sy < Formula
  desc "Modern rsync alternative - Fast, parallel file synchronization"
  homepage "https://github.com/nijaru/sy"
  version "0.7.0"
  license "MIT"
  head "https://github.com/nijaru/sy.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/nijaru/sy/releases/download/v0.7.0/sy-aarch64-apple-darwin.tar.gz"
      sha256 "1e06a3b1204c3e5864b8c2c31eb081ba402f3d46bfb7e3f3ba1d41c32815328d"
    end

    on_intel do
      # No prebuilt binary for Intel yet - build from source
      url "https://github.com/nijaru/sy/archive/refs/tags/v0.7.0.tar.gz"
      sha256 "6a35f60e209adc335c424b579af55a69ce10817ed21981f72441523cea31ecd3"
      depends_on "rust" => :build
    end
  end

  def install
    if File.file?("sy")
      bin.install "sy"
      # The 0.4 tarball still uses a separate SSH helper.
      bin.install "sy-remote" if File.file?("sy-remote")
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    # Test basic functionality
    system bin/"sy", "--version"

    # Test that sy can display help
    assert_match "--dry-run", shell_output("#{bin}/sy --help")

    # Test local sync
    (testpath/"source").mkpath
    (testpath/"source/test.txt").write("test content")
    system bin/"sy", "#{testpath}/source/", testpath/"dest"
    assert_predicate testpath/"dest/test.txt", :exist?
    assert_equal "test content", (testpath/"dest/test.txt").read
  end
end
