class DupsterCli < Formula
  desc "Duplicate file finder with an interactive terminal UI"
  homepage "https://github.com/karimz1/dupster"
  version "1.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.1/dupster-darwin-arm64"
      sha256 "c5bf9fcbc938075a088e891a0be710f5ea117d8cd89e4734f3c1547ef52cb510"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.1/dupster-darwin-amd64"
      sha256 "b3744c2391f011269b63c72400df5cc8255a23fbea8b4f4a7d32a3a144786baf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.1/dupster-linux-arm64"
      sha256 "b13180fcb5e1ed00b3d3590dbfb7f3e8e407a9f821fd71472db64959eadeda69"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.1/dupster-linux-amd64"
      sha256 "e2463179f4ea0cd303fe700cc067968a3eecd044feb1c494a55afcc5a79bf135"
    end
  end

  def install
    bin.install Dir["dupster-*"].fetch(0) => "dupster"
  end

  test do
    assert_match "Dupster", shell_output("#{bin}/dupster --help")
  end
end
