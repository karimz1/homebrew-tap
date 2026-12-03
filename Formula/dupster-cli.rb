class DupsterCli < Formula
  desc "Duplicate file finder with an interactive terminal UI"
  homepage "https://github.com/karimz1/dupster"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v0.2.0/dupster-darwin-arm64"
      sha256 "0cd623b5a21fac578bbebde806a89ef0827038303d4d346005123684f4d8c762"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v0.2.0/dupster-darwin-amd64"
      sha256 "8521fb3b395b3ac3b325b3cb6e263c3f9621f6e396205d99d5d10e117256afa1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v0.2.0/dupster-linux-arm64"
      sha256 "f6f26b3d71a3295113238012260da25db5879b1a0f3b78db34f68547ffa6050b"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v0.2.0/dupster-linux-amd64"
      sha256 "2fb039dd770c8fc811baa8983c2265d45f1b9730877310055c93f4db400e937f"
    end
  end

  def install
    bin.install Dir["dupster-*"].fetch(0) => "dupster"
  end

  test do
    assert_match "Dupster", shell_output("#{bin}/dupster --help")
  end
end
