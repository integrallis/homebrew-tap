class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.76"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.76/rankcli-macos-aarch64"
      sha256 "0f163260647b7f22022138e9a0f2d8fb45c9ee858536d8efd274e26286bb39af"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.76/rankcli-macos-x86_64"
      sha256 "3892c8b6075858b2c019917a9e766041f1c696bc3c565bb2a55ac99e8971c93e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.76/rankcli-linux-aarch64"
      sha256 "dd0874fd891373d12ee1d27715503a322424df48c8a13fbd9f10217262d2b404"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.76/rankcli-linux-x86_64"
      sha256 "a9930f7e1139167a6589b4cdb7c3938b2eaedb467b346b4c81c8bb08d8459c52"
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
