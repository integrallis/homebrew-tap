class Modeljars < Formula
  desc "Discover and securely prefetch qualified local AI models"
  homepage "https://modeljars.org"
  version "0.1.84"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.84/modeljars-macos-aarch64"
      sha256 "f5bbb0e89774d7e9434c40cd0f5f337cd5688b3b641663b53f74a87690c3070f"
    end
    on_intel do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.84/modeljars-macos-x86_64"
      sha256 "b556850faf98b898cf120f1987daf79b5a81aadaab07e4c3e04350989e4c8c8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.84/modeljars-linux-aarch64"
      sha256 "0e64c0cf225e8349f70a0d2c18427fb536251edecc9d8faac89508daf77336ca"
    end
    on_intel do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.84/modeljars-linux-x86_64"
      sha256 "7d40783d16bc070c85a1db419f920a42ce5488db01212dad74a57f4f77c80849"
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
