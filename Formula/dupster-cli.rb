class DupsterCli < Formula
  desc "Duplicate file finder with an interactive terminal UI"
  homepage "https://github.com/karimz1/dupster"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v0.2.1/dupster-darwin-arm64"
      sha256 "04ec0293cf6a861be7c5f641021ed042c16b14156a432de5476687a92c864f50"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v0.2.1/dupster-darwin-amd64"
      sha256 "3187be74aa375fde8735e860905ae3175405b1558e5f00a757a71647eae0421a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v0.2.1/dupster-linux-arm64"
      sha256 "ea0a81ad809a2ac1c8445e7a9f78f08b17e716e7ecb54237af61356e9a5519af"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v0.2.1/dupster-linux-amd64"
      sha256 "ff67d68dfd8fae002ee23f8efdd70b22a0acec03303b36e548b28b6efd761386"
    end
  end

  def install
    bin.install Dir["dupster-*"].fetch(0) => "dupster"
  end

  test do
    assert_match "Dupster", shell_output("#{bin}/dupster --help")
  end
end
