class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.68"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.68/rankcli-macos-aarch64"
      sha256 "ccdc47dce881345a56bd42e8153b07813bc11690ebbf60f292dfc1aead3b3269"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.68/rankcli-macos-x86_64"
      sha256 "dc10b2cbaa03c0a66683f2af9e7b0935257c8f3572997cdbbed965cde57d02e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.68/rankcli-linux-aarch64"
      sha256 "c7f39ef6295a9ec4010a79280f4138d89682b2361fda748be02fafa6aed56897"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.68/rankcli-linux-x86_64"
      sha256 "84d570bff7740c16804502e7b617461884b7c2d48abc870619170ee14ed0c0fb"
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
