class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.59"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.59/rankcli-macos-aarch64"
      sha256 "cd9814979370f1cf1d3d31db9be0d1352756d1aeb269cd115770fc2b00122faf"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.59/rankcli-macos-x86_64"
      sha256 "ad0d768f698550dbb1beb5975a50ec2b7aea498777bb6bea48aac05183ad7dc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.59/rankcli-linux-aarch64"
      sha256 "fd96677f962272172aecaa9aa329d4205eec4f87702e17bd0267c788815b3ce3"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.59/rankcli-linux-x86_64"
      sha256 "31eaee37e968ea7274c4d796e86bad54cbf3a0833fd2432d7612b49151cc1bae"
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
