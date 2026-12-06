class Sy < Formula
  desc "Modern rsync alternative - Fast, parallel file synchronization"
  homepage "https://github.com/nijaru/sy"
  version "0.6.0"
  license "MIT"
  head "https://github.com/nijaru/sy.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/nijaru/sy/releases/download/v0.6.0/sy-aarch64-apple-darwin.tar.gz"
      sha256 "dc05fc76cdd9b8efc342a58cd41568fe2080f97a8c695d3f432e8e43381feba9"
    end

    on_intel do
      # No prebuilt binary for Intel yet - build from source
      url "https://github.com/nijaru/sy/archive/refs/tags/v0.6.0.tar.gz"
      sha256 "4c8ed2d8fe19b675d07d6e5d02eb4c5f3d306e8295dc1f587d8f1b8d8ab35396"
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
