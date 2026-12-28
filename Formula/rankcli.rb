class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.72"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.72/rankcli-macos-aarch64"
      sha256 "7d6bf85059a9d470b587f0a7c03c2949fa0119c1da07cb13f6f95d3032f5dc2d"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.72/rankcli-macos-x86_64"
      sha256 "75a7c5e2bd7a89f1f8c458f7570e12eacd11b6b47748fb18aca0e4cd5346470f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.72/rankcli-linux-aarch64"
      sha256 "254714bc2a2cc086b1ca67e95ed7899c43ed43098744025a066e45f3847eef03"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.72/rankcli-linux-x86_64"
      sha256 "7354f9cd12c2163af0d4e5d623091b3e51903baf56edd4727fa9b7c8c5e08ea6"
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
