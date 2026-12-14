class AxtreeAudit < Formula
  desc "Out-of-band CDP Accessibility Tree (WCAG 2.2) and pre-consent privacy auditor"
  homepage "https://github.com/koodikiht/axtree-audit"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/koodikiht/axtree-audit/releases/download/v0.2.0/axtree-audit-darwin-arm64"
      sha256 "c2c35e336ecf2e3938ece6693c48c21929dbbd1896da8180fab79f1153dd80a7"
    else
      url "https://github.com/koodikiht/axtree-audit/releases/download/v0.2.0/axtree-audit-darwin-x64"
      sha256 "60a069f82b10d599321d97b6566544c0be6561603dc7e339440104b28c86dca2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/koodikiht/axtree-audit/releases/download/v0.2.0/axtree-audit-linux-arm64"
      sha256 "6595af5b1464648386682c2bb84d5a92596e1c58fdc479281f1ce3d28bc1f575"
    else
      url "https://github.com/koodikiht/axtree-audit/releases/download/v0.2.0/axtree-audit-linux-x64"
      sha256 "7c07eea201d3186fdeadcad48fb07090625ea3fe12cf323cacea8cdc705a8fcf"
    end
  end

  def install
    bin.install Dir["axtree-audit-*"].first => "axtree-audit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axtree-audit --version")
  end
end
