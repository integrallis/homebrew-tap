class Modeljars < Formula
  desc "Discover and securely prefetch qualified local AI models"
  homepage "https://modeljars.org"
  version "0.1.83"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.83/modeljars-macos-aarch64"
      sha256 "d5d22ddd0f8b271e2c5535d32c061e9a141abe2492ea8cda718cafa6e608b8e6"
    end
    on_intel do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.83/modeljars-macos-x86_64"
      sha256 "a3895b1a92f40824a0d765809fb04cab0151e691e7afa3022599477bb092176b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.83/modeljars-linux-aarch64"
      sha256 "acdbcf706dee1a5b4b51ae25366cba39fb2b9bcb3567749e3916797ccd985775"
    end
    on_intel do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.83/modeljars-linux-x86_64"
      sha256 "5811a75bf4f57519afb39f38a38de33d2204977114a85f27d25bb715544f4a7b"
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
