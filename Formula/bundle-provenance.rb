class BundleProvenance < Formula
  desc "Post-build Electron, Mach-O, ASAR, and SourceMap supply-chain auditor"
  homepage "https://github.com/koodikiht/bundle-provenance"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/koodikiht/bundle-provenance/releases/download/v0.2.1/bundle-provenance-darwin-arm64"
      sha256 "ce443a5545a98f6b38caeea441f5dd750101f1e5f55d50eacdad79676930d407"
    else
      url "https://github.com/koodikiht/bundle-provenance/releases/download/v0.2.1/bundle-provenance-darwin-x64"
      sha256 "dd66000a2ac3ea46620e36312200062eb257247a458c049ac0e57b7bc89b8172"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/koodikiht/bundle-provenance/releases/download/v0.2.1/bundle-provenance-linux-arm64"
      sha256 "8f618d8b0b32f0da03db57f061e803217e8b24b48a3d007cefbacc48e7d3eae2"
    else
      url "https://github.com/koodikiht/bundle-provenance/releases/download/v0.2.1/bundle-provenance-linux-x64"
      sha256 "cc2abaadea78f691deef8167f79e26c95809b6be02b6474026ac507df8e3cd6f"
    end
  end

  def install
    bin.install Dir["bundle-provenance-*"].first => "bundle-provenance"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bundle-provenance --version")
  end
end
