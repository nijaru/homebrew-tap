class Og < Formula
  desc "Local semantic code search — keywords and static embeddings"
  homepage "https://github.com/nijaru/omengrep"
  url "https://github.com/nijaru/omengrep/releases/download/v0.0.4/og-aarch64-apple-darwin.tar.gz"
  sha256 "535338ccd5fc36c253f9b2ae9fca5dbd6ab65f46290376f0588b1d12e9ba98e4"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "og"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/og --version")
    assert_match "Semantic code search", shell_output("#{bin}/og --help")
  end
end
