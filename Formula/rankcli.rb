class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.65"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.65/rankcli-macos-aarch64"
      sha256 "78101f591232e27076566716b7cfa45e131206512fcefd12ca7f5b63669f6bf1"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.65/rankcli-macos-x86_64"
      sha256 "0146bc20a6ac4a16e1685f95d84f9f0ce9ac9941c762775c446d3697db9f559c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.65/rankcli-linux-aarch64"
      sha256 "521afec81ef397d9ddc26e8f68578858a1353fff0702e599eb22b7d51f1a284b"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.65/rankcli-linux-x86_64"
      sha256 "e99d7e80e1f7824d8cde263dc3a7f93ee5ba68df61e178181b4bea7efcfc3967"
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
