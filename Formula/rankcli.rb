class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.67"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.67/rankcli-macos-aarch64"
      sha256 "3d21d5c528f8a565a0ef7cbe5918f8f5790b808a1039a783c867c8c21d694808"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.67/rankcli-macos-x86_64"
      sha256 "d48f43396391152d1b994f385a094c1b8f726baba3ffab26077e072f83d9ab8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.67/rankcli-linux-aarch64"
      sha256 "d3b9adfc6dc7e42b01449b4024b086a0379346f91f60dd2825f3b46935931f08"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.67/rankcli-linux-x86_64"
      sha256 "a7713bcee11edc2e72c8aef3c45e6fca2e4885ab312375f4fc96adae95393452"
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
