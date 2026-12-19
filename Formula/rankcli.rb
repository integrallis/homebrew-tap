class Rankcli < Formula
  desc "Ship code, get ranked - SEO/GEO audits for CI/CD"
  homepage "https://rankcli.dev"
  version "0.0.62"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.62/rankcli-macos-aarch64"
      sha256 "d5ad7decc67abeefa5d7be427946c3ee09d2f2ade9a6bdbe907163780239e180"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.62/rankcli-macos-x86_64"
      sha256 "4b3b0a70100800859c479dd54e3b698db3e4bc15fd88a2c75fdb72512f4e9654"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.62/rankcli-linux-aarch64"
      sha256 "9a81a44ec0f161d9ba1f8505735e7b87dcc3808b955754512ed6d64f826a045b"
    end
    on_intel do
      url "https://github.com/integrallis/rankcli/releases/download/v0.0.62/rankcli-linux-x86_64"
      sha256 "657d58f28be0de44b81ed7a7873137050a782f26ecd5c56b1659a8c5c2553e2b"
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
