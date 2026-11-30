class Sy < Formula
  desc "Modern rsync alternative - Fast, parallel file synchronization"
  homepage "https://github.com/nijaru/sy"
  version "0.5.0"
  license "MIT"
  head "https://github.com/nijaru/sy.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/nijaru/sy/releases/download/v0.5.0/sy-aarch64-apple-darwin.tar.gz"
      sha256 "7e70fbeb990235cdc89af60776e271b04897e157cea0147c0c86d000e94720ef"
    end

    on_intel do
      # No prebuilt binary for Intel yet - build from source
      url "https://github.com/nijaru/sy/archive/refs/tags/v0.5.0.tar.gz"
      sha256 "448708672c106fcb9064cdc4c4cfc4944cf44f5d17adcf9c98862de6dd6ab4d9"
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
