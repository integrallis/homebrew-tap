class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.74"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.74/rankcli-macos-aarch64"
      sha256 "4d4894e3fc834c77b183171ea16bad07d20423407cb08c32044b3ef298b1211c"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.74/rankcli-macos-x86_64"
      sha256 "412cb4e18e38510914b75502d78547f39b644dbd4e66045ef0ce02b2580a1461"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.74/rankcli-linux-aarch64"
      sha256 "3524556b691c4528c473edd0361bd98b643d036c783ec7cee14fb72dfc6cd1a7"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.74/rankcli-linux-x86_64"
      sha256 "c002ea5f8c8d0fef173fb3b6767e72e1a30b3aa1dc51c64e383fca3bbfdddaf2"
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
