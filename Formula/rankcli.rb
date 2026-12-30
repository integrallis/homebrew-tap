class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.78"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.78/rankcli-macos-aarch64"
      sha256 "f352ded4fd5fd7d219ca9deff4c3dd62d68b94916c999f2fd59b048302115056"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.78/rankcli-macos-x86_64"
      sha256 "7522ad3be4eb3ca21fa1424f570975a8ac6893e1cdce0b3cc1e1c9abf916893a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.78/rankcli-linux-aarch64"
      sha256 "b47bc35131bb5f177aafc9e40780a17d3f735bd5ab49069af5b2bf4fc3fd67d6"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.78/rankcli-linux-x86_64"
      sha256 "96932ee1ea2aedf80c84ccffb7a53342ec1c2f42b1d63770e14f047e20efd770"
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
