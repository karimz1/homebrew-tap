class DupsterCli < Formula
  desc "Duplicate file finder with an interactive terminal UI"
  homepage "https://github.com/karimz1/dupster"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.0.1/dupster-darwin-arm64"
      sha256 "83cd980ed5aea2e2a374c26f948e19eaea8506c8e7e31165dd3a0ca67b47d468"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.0.1/dupster-darwin-amd64"
      sha256 "f945cb75592741786a08a04509963650a7eb3adb43aefc4d5573faa19568c9aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.0.1/dupster-linux-arm64"
      sha256 "ac022125d41a43af9c293db7b828cb976d3debbab98bdab7b97cdc7d621fdf04"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.0.1/dupster-linux-amd64"
      sha256 "6cb5c9063faa2bc4f58be8d4a22ac05b361dd373d4fad75df19c440a6f3d6f93"
    end
  end

  def install
    bin.install Dir["dupster-*"].fetch(0) => "dupster"
  end

  test do
    assert_match "Dupster", shell_output("#{bin}/dupster --help")
  end
end
