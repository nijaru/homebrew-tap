class Tk < Formula
  desc "Minimal task tracker CLI"
  homepage "https://github.com/nijaru/tk"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nijaru/tk/releases/download/v#{version}/tk_darwin_arm64.tar.gz"
      sha256 "af1afcce58a19581c94b1db199e666cad3cd3350ca597a5863370b28dff6e433"
    end
    on_intel do
      url "https://github.com/nijaru/tk/releases/download/v#{version}/tk_darwin_amd64.tar.gz"
      sha256 "78b33015b02e06759e63e0ee50c4c6add08eff2a2131db23fb85ffcf6f9d3715"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nijaru/tk/releases/download/v#{version}/tk_linux_arm64.tar.gz"
      sha256 "c0fa7c1713dd2c87b6d50ed809cef84434a2d358758d1ccab1f7177a725986aa"
    end
    on_intel do
      url "https://github.com/nijaru/tk/releases/download/v#{version}/tk_linux_amd64.tar.gz"
      sha256 "d72f9b8d45802d394ac1b44d916cf81939814fe1213d8942d96e9b6f3d7e0deb"
    end
  end

  def install
    bin.install "tk"
  end

  test do
    system "#{bin}/tk", "--version"
  end
end
