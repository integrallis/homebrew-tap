class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.64"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.64/rankcli-macos-aarch64"
      sha256 "771c1f55ad55a2cbe6d3977a25e6d49786f566311087a5e95dc61d883fe3a737"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.64/rankcli-macos-x86_64"
      sha256 "8498b0a95d6884b05652790a482173ca068d70f68dacbd68d2f318660c07889f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.64/rankcli-linux-aarch64"
      sha256 "7fa1ac92298f72ed869932986dd2e68f8ca365b01476f331eaa6593f354e519f"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.64/rankcli-linux-x86_64"
      sha256 "b0c758aa712607bd6beaaa137180e70614c9d7e7f9e5bd2c92299e7c6973ecb8"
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
