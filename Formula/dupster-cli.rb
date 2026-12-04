class DupsterCli < Formula
  desc "Duplicate file finder with an interactive terminal UI"
  homepage "https://github.com/karimz1/dupster"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.0.0/dupster-darwin-arm64"
      sha256 "f200ba03db732b0fbfda8552ef1fbc596f12152ff3cb84e66214a653b3f6ca7a"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.0.0/dupster-darwin-amd64"
      sha256 "a1927697486059890111a05cce2969c2c6d8fcf34b7c3d6e7254ce9f37fbd3a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.0.0/dupster-linux-arm64"
      sha256 "11f2b812770d8c365b88c195da4f0b6314589b859f0d17a5be2f092ca8044176"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.0.0/dupster-linux-amd64"
      sha256 "84a36239b2cf433916dc22bf2bf179feb1dca5e8b6e25e2e33e2511150e96736"
    end
  end

  def install
    bin.install Dir["dupster-*"].fetch(0) => "dupster"
  end

  test do
    assert_match "Dupster", shell_output("#{bin}/dupster --help")
  end
end
