class Mfcqi < Formula
  desc "Multi-Factor Code Quality Index for Java codebases"
  homepage "https://github.com/integrallis/mfcqi-java"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.9.0/mfcqi-macos-aarch64"
      sha256 "6d75bd48a8ef532de8e7f7c829e4e97a2b416c7ad05b1dd4f7dc6be697591f58"
    end
    on_intel do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.9.0/mfcqi-macos-x86_64"
      sha256 "4cad50e79d30b854bd31551dfcd6928003e16daa8a22e4751e9cd8597d05bb76"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.9.0/mfcqi-linux-x86_64"
      sha256 "608568cac712bc7c93b69809160ee512bce3af639bac889886d80c6f6fc32aea"
    end
  end

  def install
    bin.install Dir["mfcqi-*"].first => "mfcqi"
  end

  test do
    assert_match "mfcqi-java", shell_output("#{bin}/mfcqi --version")
  end
end
