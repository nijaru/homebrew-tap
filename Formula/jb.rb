class Jb < Formula
  desc "Background job manager for AI agents"
  homepage "https://github.com/nijaru/jb"
  version "0.0.18"
  license "MIT"
  head "https://github.com/nijaru/jb.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/nijaru/jb/releases/download/v#{version}/jb-aarch64-apple-darwin.tar.gz"
      sha256 "6f7a6568abdda7c5026673889ec08778c38c2d478e45c9dce3cbc54e4c8d1459"
    end

    on_intel do
      url "https://github.com/nijaru/jb/archive/refs/tags/v#{version}.tar.gz"
      sha256 "18b695fc66ba3604b4798821359679c8aff5fc0b6d8be3110cf3806c98752713"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nijaru/jb/releases/download/v#{version}/jb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7daac109e9ec2cfc36634077723b0b4fb71807deb01d6a6a629078d6b44ce911"
    end

    on_intel do
      url "https://github.com/nijaru/jb/releases/download/v#{version}/jb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe318eaf764281b7681af3b42b382fd2f6177379d53bec6ae967c2373186564b"
    end
  end

  def install
    if File.exist?("jb")
      bin.install "jb"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jb --version")
    assert_match "Background job manager", shell_output("#{bin}/jb --help")
  end
end
