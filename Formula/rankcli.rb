class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.79"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.79/rankcli-macos-aarch64"
      sha256 "f9727f2c2dd1f8cb3f7537d11d7859265061d6be93691f167cdcad9655410ffa"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.79/rankcli-macos-x86_64"
      sha256 "05b92be83cb5c36865d02955a713c4406d23ac8e4ef0b34fdf0395ba7a5af98c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.79/rankcli-linux-aarch64"
      sha256 "1bab12f8368502a4860aeed324c96b6d662695221a6980042915010acc77d704"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.79/rankcli-linux-x86_64"
      sha256 "418fca06970eef4cdb00ed3ccbe86e127c5fcd64ddf237f6c255d440d69dadc7"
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
