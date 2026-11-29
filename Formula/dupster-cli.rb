class DupsterCli < Formula
  desc "Duplicate file finder with an interactive terminal UI"
  homepage "https://github.com/karimz1/dupster"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v0.1.0/dupster-darwin-arm64"
      sha256 "2260036a3455504a8935a473b360ddba1efdb091f1525e46434e497dd53e47da"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v0.1.0/dupster-darwin-amd64"
      sha256 "31fe0ad8a4d8a8ed8da659c88ccf94bebb7093d9ef213cdfad481188c31fe704"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v0.1.0/dupster-linux-arm64"
      sha256 "0f6c83649600a61780986cc3cd115df33543446b370600b9e24df3e0adb9a38d"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v0.1.0/dupster-linux-amd64"
      sha256 "cc11b4936f6f24a41728f8b3ee4281d244566f397443fdcf09f89de5c40cbcc7"
    end
  end

  def install
    bin.install Dir["dupster-*"].fetch(0) => "dupster"
  end

  test do
    assert_match "Dupster", shell_output("#{bin}/dupster --help")
  end
end
