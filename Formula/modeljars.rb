class Modeljars < Formula
  desc "Discover and securely prefetch qualified local AI models"
  homepage "https://modeljars.org"
  version "0.1.85"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.85/modeljars-macos-aarch64"
      sha256 "44060b5a5916442632db47f8b0540e23b48cf8c631b1b4293f876f38fb1f2c42"
    end
    on_intel do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.85/modeljars-macos-x86_64"
      sha256 "3ccde0dbd6ff67431b0195cc4758c3a5944645d45a0a9b7df01a73d252ce03a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.85/modeljars-linux-aarch64"
      sha256 "2cb3969edcd50e938eb5de0b76337af504b1cc3822b2af6338136d19a67428a3"
    end
    on_intel do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.85/modeljars-linux-x86_64"
      sha256 "18ccc6cfb74aa383f277eb4ee0e131c6792e0a78f7c9df6444ce4bdc9e678070"
    end
  end

  def install
    bin.install Dir["modeljars-*"].first => "modeljars"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/modeljars version")
    search = shell_output("#{bin}/modeljars search fintech --output json")
    assert_match "king3djbl_nexus_finance_gguf_q4_k_m", search
  end
end
