class Sy < Formula
  desc "Modern rsync alternative - Fast, parallel file synchronization"
  homepage "https://github.com/nijaru/sy"
  version "0.7.2"
  license "MIT"
  head "https://github.com/nijaru/sy.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/nijaru/sy/releases/download/v#{version}/sy-aarch64-apple-darwin.tar.gz"
      sha256 "0d1e6dc0f8d22d43e036d501c8c07759838a7c74546c36b26afb7f5ff9fcb5b4"
    end

    on_intel do
      # No prebuilt binary for Intel yet - build from source
      url "https://github.com/nijaru/sy/archive/refs/tags/v#{version}.tar.gz"
      sha256 "850df90060c4e6239161767e8079e166d30f0bd81ab8f7de8370f4bd89fa0d64"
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
