class Modeljars < Formula
  desc "Discover and securely prefetch qualified local AI models"
  homepage "https://modeljars.org"
  version "0.1.86"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.86/modeljars-macos-aarch64"
      sha256 "565d65e67f8010291961fa65afd948b4110ec9aca78374d8660847b8e3bdaa42"
    end
    on_intel do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.86/modeljars-macos-x86_64"
      sha256 "dade0d73d44447d1908e0884896a1fda40d5d8655d37400cf42a86e095b9fa96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.86/modeljars-linux-aarch64"
      sha256 "846f8931bbed599fa5b2bb57f4c8179c1c02e715755127308f458a292af5b7ce"
    end
    on_intel do
      url "https://github.com/ModelJars/modeljars/releases/download/v0.1.86/modeljars-linux-x86_64"
      sha256 "5e5c196f233032b0fa2928b9abfc19195f93b96452fc39c4d606dff5b1bce6cc"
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
