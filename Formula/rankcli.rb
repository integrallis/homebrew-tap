class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.73"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.73/rankcli-macos-aarch64"
      sha256 "4c9b63a33c51b6c0657840a9ae852fcbfbf30994bb60796fff88dfb2d0cc0c48"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.73/rankcli-macos-x86_64"
      sha256 "f436440d170e40a4f2e55ff68da342d24c1c06dd791fde7510ed32431a8a4eb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.73/rankcli-linux-aarch64"
      sha256 "60f58053d0a790dd12380c5d1dbb3a5092a16046dc0cb948d1b3ba620dddc84b"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.73/rankcli-linux-x86_64"
      sha256 "ba97b1b6cdf028acd4d91ec42fa6649086f238b21250cadcfc571880ae7915ce"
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
