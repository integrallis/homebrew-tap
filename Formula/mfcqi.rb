class Mfcqi < Formula
  desc "Multi-Factor Code Quality Index for Java codebases"
  homepage "https://github.com/integrallis/mfcqi-java"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.9.0/mfcqi-macos-aarch64"
      sha256 "e65e4a1f8c9929f93a21bd8f1b41a2dbf119012fbfd6669ef08102a91729d5a8"
    end
    on_intel do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.9.0/mfcqi-macos-x86_64"
      sha256 "38e697aa058407713a0be735939c005213de6b7a19cc31489a2b492f6e744989"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/integrallis/mfcqi-java/releases/download/v0.9.0/mfcqi-linux-x86_64"
      sha256 "a4c6a86a9e9ad07e3c27fc9cc5328961094c6674478e106ffb1d5e23309b4986"
    end
  end

  def install
    bin.install Dir["mfcqi-*"].first => "mfcqi"
  end

  test do
    assert_match "mfcqi-java", shell_output("#{bin}/mfcqi --version")
  end
end
