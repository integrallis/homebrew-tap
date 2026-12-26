class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.66"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.66/rankcli-macos-aarch64"
      sha256 "ebf65d4894f11fe6b8bce21f92de34717e97f1fab79eb6aa29b60b86a7655396"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.66/rankcli-macos-x86_64"
      sha256 "9c304f71af3d26efc6a0dae67ccf37a92f8518a10f0a84cc3d35b09f7c935807"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.66/rankcli-linux-aarch64"
      sha256 "24c6d75a2a7329fdbad33f52c1dde33e1c57cb0170ec533459a70eff1c98c795"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.66/rankcli-linux-x86_64"
      sha256 "c29da70664c5706873751e6dfd6fccbb56fed8dd63b7ee6f2baf4b833798f21c"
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
