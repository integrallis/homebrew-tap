class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.61"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.61/rankcli-macos-aarch64"
      sha256 "1a4dce3062a767dada150ebcee715fe54036c3bbfa1269446455ab42995c4b9a"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.61/rankcli-macos-x86_64"
      sha256 "4fd61dfa20e629bf5cc920df30734f48cb444f2a78cd309db70a39ed906d629b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.61/rankcli-linux-aarch64"
      sha256 "6d998dbab540dc47ae28313d86e9f2651020aa1728d8ee85282d3e85727e3d40"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.61/rankcli-linux-x86_64"
      sha256 "71288de71ccbd03d8548460f29d330a8fe482b7cfd76043b6681665c9402c4cc"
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
