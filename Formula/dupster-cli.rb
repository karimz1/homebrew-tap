class DupsterCli < Formula
  desc "Duplicate file finder with an interactive terminal UI"
  homepage "https://github.com/karimz1/dupster"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.1.0/dupster-darwin-arm64"
      sha256 "3baac460672a025490cd9b6aaf02f8372c82e298740491ffe2e09ba8a03e4d00"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.1.0/dupster-darwin-amd64"
      sha256 "f9162119168404529112ab25f5f8fd8ab0c41ff8cb5a5feacaf0e4c0d08f7b45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.1.0/dupster-linux-arm64"
      sha256 "a914145a66adfcc3f87daa3d852ea41f486a585be8b8c28e35eaeba663143897"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.1.0/dupster-linux-amd64"
      sha256 "d6c6ecc1e23d6a7161129d3410ed544705872a92a4d8147c8898180c11537a71"
    end
  end

  def install
    bin.install Dir["dupster-*"].fetch(0) => "dupster"
  end

  test do
    assert_match "Dupster", shell_output("#{bin}/dupster --help")
  end
end
