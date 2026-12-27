class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.69"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.69/rankcli-macos-aarch64"
      sha256 "2ad7f35711b4ad7e0a554ef184abed6ad12997d1196f32789221391c17f70874"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.69/rankcli-macos-x86_64"
      sha256 "c028ee2175ec610e5f7ac3dcb3e01024627dfdb8397523916a4ff4a6a0e03706"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.69/rankcli-linux-aarch64"
      sha256 "634b007e7287198909b17605fd24e812da6ea9f769e9303b963f65406c7b389c"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.69/rankcli-linux-x86_64"
      sha256 "470203b867f1d446b46a5f8a8e80f3ef1ce5dc113126c6fb1bad8bf75af44fc3"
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
