class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.75"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.75/rankcli-macos-aarch64"
      sha256 "ea81d35aecfefcbcc866ec6f582bd05a71a58a9823e81327c74529a3665e6bfa"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.75/rankcli-macos-x86_64"
      sha256 "ae165c4c8ecd4e005bfe3c547c71b8f2e4aaeee6fc6d14701e04e744cc9ced48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.75/rankcli-linux-aarch64"
      sha256 "094450ca80da9067e3a7720f78631d0f32418b9695b1cf80338829067dceb5b8"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.75/rankcli-linux-x86_64"
      sha256 "2b4b07af4d3a65ebcca758801be7e5d77ee45c065fa55629d545b808710d853f"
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
