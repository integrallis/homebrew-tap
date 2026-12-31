class Mfcqi < Formula
  desc "Multi-Factor Code Quality Index for Java codebases"
  homepage "https://github.com/integrallis/mfcqi-java"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.8.0/mfcqi-macos-aarch64"
      sha256 "05a1c10a480106b8549b926bfa0f197ee542a5a960b01c582195fde84c7f811d"
    end
    # Intel macOS: no native binary is published; use the JVM distribution or build from source.
  end

  on_linux do
    on_intel do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.8.0/mfcqi-linux-x86_64"
      sha256 "1537020be686cae52b66d6d1a9b9bded79752daa280ecd0c39d58d840ccba99d"
    end
  end

  def install
    bin.install Dir["mfcqi-*"].first => "mfcqi"
  end

  test do
    assert_match "mfcqi-java", shell_output("#{bin}/mfcqi --version")
  end
end
