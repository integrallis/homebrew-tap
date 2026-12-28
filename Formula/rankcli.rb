class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.71"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.71/rankcli-macos-aarch64"
      sha256 "de04ff496339845982f20e618000285c5e4774e89050aa0faca3712a22ff545e"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.71/rankcli-macos-x86_64"
      sha256 "38e273b8f497a7d6091626c4379561d6fdf970a2d6be1c08b078860858141599"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.71/rankcli-linux-aarch64"
      sha256 "fbb10051c8898dc83531022068d7bc103d6555f53d465df41dc8c3daa7d55024"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.71/rankcli-linux-x86_64"
      sha256 "f2176c6ac6a4abc2bc4b1403331cfbe4921864ee18c0efd47cb3d0eaf3300889"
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
