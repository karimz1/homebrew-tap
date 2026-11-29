class DupsterCli < Formula
  desc "Duplicate file finder with an interactive terminal UI"
  homepage "https://github.com/karimz1/dupster"
  version "0.0.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v0.0.9/dupster-darwin-arm64"
      sha256 "eaacfd808fb5304560f57f97cf2a3791a5781888071d18518e155fe9b1aa2e9c"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v0.0.9/dupster-darwin-amd64"
      sha256 "05ab5fc9363231a75a907786e03d9d420c7e6a7e9deed44c1ed3ef5ab224477f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v0.0.9/dupster-linux-arm64"
      sha256 "69cdc59917bd826078ebfe3c1f3add515a1bcdea654c787f6c4dbfaa42bcb284"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v0.0.9/dupster-linux-amd64"
      sha256 "4deb4e53cfc3f42df86d219f61d9eff1109bba50a8339322d18b4ec8ace3c0bd"
    end
  end

  def install
    bin.install Dir["dupster-*"].fetch(0) => "dupster"
  end

  test do
    assert_match "Dupster", shell_output("#{bin}/dupster --help")
  end
end
