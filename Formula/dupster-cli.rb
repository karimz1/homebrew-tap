class DupsterCli < Formula
  desc "Duplicate file finder with an interactive terminal UI"
  homepage "https://github.com/karimz1/dupster"
  version "1.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.2/dupster-darwin-arm64"
      sha256 "eec80a16a97ea40b00bdc914f992673a528b87e8bb65be45ac54d3e41f6f3e00"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.2/dupster-darwin-amd64"
      sha256 "a1227b03dd10e241e959fc6c45a504d59edf083015c62b61bc8510172a55a793"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.2/dupster-linux-arm64"
      sha256 "e4bd0c399dc95114766862359fc313fe4b45dba6db8f85111dd148b7cc2f45d0"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.2/dupster-linux-amd64"
      sha256 "e772353e46c7e91c3dbb7f1448a19031c876943e158c4843f60e9a966816eb86"
    end
  end

  def install
    bin.install Dir["dupster-*"].fetch(0) => "dupster"
  end

  test do
    assert_match "Dupster", shell_output("#{bin}/dupster --help")
  end
end
