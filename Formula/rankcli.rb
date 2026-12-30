class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.77"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.77/rankcli-macos-aarch64"
      sha256 "ccafe9e92ed303cf8741280cd2c8ebb82097147556cf24af8470de686250ad28"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.77/rankcli-macos-x86_64"
      sha256 "51cfa725f9c3f105cc0f1074e62de8eb62f8148fb11e311047c81521928430ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.77/rankcli-linux-aarch64"
      sha256 "6b1e9cfb4038eb244388e90cc5eea7db216e902028687d28b1bd1a89b8d760a3"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.77/rankcli-linux-x86_64"
      sha256 "23085a6bc9d37af5dc324519845746ca64bbe42143767d455914bf122409cb21"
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
