class Og < Formula
  desc "Local semantic code search — keywords and static embeddings"
  homepage "https://github.com/nijaru/omengrep"
  url "https://github.com/nijaru/omengrep/releases/download/v0.0.5/og-aarch64-apple-darwin.tar.gz"
  sha256 "657db9cef213ac0a3a94cd2eb11d58a67d2ba8490fc333d0542b5adf48cc7b31"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "og"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/og --version")
    assert_match "packaged_probe", pipe_output("#{bin}/og --no-semantic -q packaged_probe -", "fn packaged_probe() {}", 0)
  end
end
