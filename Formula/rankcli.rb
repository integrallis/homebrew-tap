class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.63"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.63/rankcli-macos-aarch64"
      sha256 "ffedd4ceb0c2112b1ed32fdb09a6445982645da884a63e14d12f025497b031db"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.63/rankcli-macos-x86_64"
      sha256 "282f91e527bfa24c7efa1f3e1ae9a7791064395a746138c0f120acf4339d292a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.63/rankcli-linux-aarch64"
      sha256 "a020578e8ef7e30f2aa20b364ce00d464df1878e39fdcd5ece094111df5f84ee"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.63/rankcli-linux-x86_64"
      sha256 "817f40043b626cc65bb2737a0fc9a26fa2927fae49320af7059e35c805bae539"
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
