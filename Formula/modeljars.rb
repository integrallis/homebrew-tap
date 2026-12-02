class Modeljars < Formula
  desc "Discover and securely prefetch qualified local AI models"
  homepage "https://modeljars.org"
  version "0.1.82"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.82/modeljars-macos-aarch64"
      sha256 "cd08f4c61a8207b8d59da8d726d500f1963fc15e6668134fac4b7699aa1573be"
    end
    on_intel do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.82/modeljars-macos-x86_64"
      sha256 "a485892c47981971f1e151cb75f7ddeab8c54db2106ae85492650f3459001407"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.82/modeljars-linux-aarch64"
      sha256 "53f2755156160e87468970ee8bf167bcf70a7a9a5c61f722fbbadb5780e37f3d"
    end
    on_intel do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.82/modeljars-linux-x86_64"
      sha256 "bfc064c1ef8fdb248153ee0336f356692b772d76d9c23eecaacf35673adc05c0"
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
