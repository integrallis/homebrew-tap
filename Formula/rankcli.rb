class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.70"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.70/rankcli-macos-aarch64"
      sha256 "4dbd00028e18a7ce1591c0f940a907eae4068802e65aa597f206d37a152dea08"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.70/rankcli-macos-x86_64"
      sha256 "7d125bc40d66998e200e606d49ef9538ff255943d90e29dda11b5056d01e6121"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.70/rankcli-linux-aarch64"
      sha256 "7b2e869282ee1fcd1887a203936811a54fd39ef2badff406f886b7eddcdc312b"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.70/rankcli-linux-x86_64"
      sha256 "37e71679a0604c773bbb5771d90c32e3e11a2addbe0bdb400c05447d36866841"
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
