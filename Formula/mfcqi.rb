class Mfcqi < Formula
  desc "Multi-Factor Code Quality Index for Java codebases"
  homepage "https://github.com/integrallis/mfcqi-java"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.8.0/mfcqi-macos-aarch64"
      sha256 "e33b4efc1872837552570fe9c398c57ddcd4293d3498950b3c92e22ca899f7d2"
    end
    on_intel do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.8.0/mfcqi-macos-x86_64"
      sha256 "9d89f5ea513d0e95a8ba89e1a11c8dab9af7db8828009f0cabb5a7f950c0722d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.8.0/mfcqi-linux-x86_64"
      sha256 "a6e1d24c55542e9d087f73eb49902ee1b6c8578db99965e60c226e20e38bf390"
    end
  end

  def install
    bin.install Dir["mfcqi-*"].first => "mfcqi"
  end

  test do
    assert_match "mfcqi-java", shell_output("#{bin}/mfcqi --version")
  end
end
