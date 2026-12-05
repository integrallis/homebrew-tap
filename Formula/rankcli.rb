class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.60"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.60/rankcli-macos-aarch64"
      sha256 "6db4ed4ae746a930c08f6729320b3c0104afcc2ddab9e3245e5a731ecc2b55f3"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.60/rankcli-macos-x86_64"
      sha256 "705ca3c6502b657b8ad7f04e24e40d1755f071d4008a9203387f2586d25a710f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.60/rankcli-linux-aarch64"
      sha256 "d41913f9433a84ca1f84378d1399ff61ffd562c6c40c7a5aefd927adffb93ccd"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.60/rankcli-linux-x86_64"
      sha256 "3dfb6dc9a2661359babaed5ab15e949dcc6e2656f73ed0c3efb876943ccbe2b1"
    end
  end

  def install
    bin.install Dir["rankcli-*"].first => "rankcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rankcli --version")
    assert_match "audit", shell_output("#{bin}/rankcli --help")
  end
end
