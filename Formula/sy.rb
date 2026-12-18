class Sy < Formula
  desc "Modern rsync alternative - Fast, parallel file synchronization"
  homepage "https://github.com/nijaru/sy"
  version "0.7.1"
  license "MIT"
  head "https://github.com/nijaru/sy.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/nijaru/sy/releases/download/v0.7.1/sy-aarch64-apple-darwin.tar.gz"
      sha256 "77850fcde932feb1bbc2d7c8958ad2764f4da2757f2ebfcce1da313c16799ea9"
    end

    on_intel do
      # No prebuilt binary for Intel yet - build from source
      url "https://github.com/nijaru/sy/archive/refs/tags/v0.7.1.tar.gz"
      sha256 "df6b3f9df45ec2c4ff43b166553253c898e664b65abc1a64e9326c9e65369222"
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
