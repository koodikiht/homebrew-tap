class BundleProvenance < Formula
  desc "Post-build Electron, Mach-O, ASAR, and SourceMap supply-chain auditor"
  homepage "https://github.com/koodikiht/bundle-provenance"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/koodikiht/bundle-provenance/releases/download/v0.2.0/bundle-provenance-darwin-arm64"
      sha256 "ff52659229a3b983db98dcd08284f4da5eae4aa9dd30bc2d667d6e92d3568573"
    else
      url "https://github.com/koodikiht/bundle-provenance/releases/download/v0.2.0/bundle-provenance-darwin-x64"
      sha256 "7a28d9cd819389b2c5d9041bba3dd18f2aa65842fb5bf21055100d4a9ca2468b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/koodikiht/bundle-provenance/releases/download/v0.2.0/bundle-provenance-linux-arm64"
      sha256 "9beb4f98783f56beb3cee1c5a52f28099512d42bfff1686765fec2882c40e216"
    else
      url "https://github.com/koodikiht/bundle-provenance/releases/download/v0.2.0/bundle-provenance-linux-x64"
      sha256 "3303644a4576f1f5bda9cd95b031ba09a9c84d20e70decd10f41a45a3cbf8b1a"
    end
  end

  def install
    bin.install Dir["bundle-provenance-*"].first => "bundle-provenance"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bundle-provenance --version")
  end
end
