class AxtreeAudit < Formula
  desc "Out-of-band CDP Accessibility Tree (WCAG 2.2) and pre-consent privacy auditor"
  homepage "https://github.com/koodikiht/axtree-audit"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/koodikiht/axtree-audit/releases/download/v0.2.1/axtree-audit-darwin-arm64"
      sha256 "31c2771226e9d3c0d8058c1a6f0f6cdbff16643ec0d0b3bc3951d612005d19d7"
    else
      url "https://github.com/koodikiht/axtree-audit/releases/download/v0.2.1/axtree-audit-darwin-x64"
      sha256 "10b325c223ef0c186df597f78f85239d1da0f32771779350007c49b0dac44b51"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/koodikiht/axtree-audit/releases/download/v0.2.1/axtree-audit-linux-arm64"
      sha256 "fe95f4761f3631d0d93020ae84a42d8e5101df5d2c3d0aafc5c48c8251119c72"
    else
      url "https://github.com/koodikiht/axtree-audit/releases/download/v0.2.1/axtree-audit-linux-x64"
      sha256 "737f607c4444dcd47a3f642d38c6ecff97329c92ac7f340e9b4a7b6fb356f5bd"
    end
  end

  def install
    bin.install Dir["axtree-audit-*"].first => "axtree-audit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axtree-audit --version")
  end
end
