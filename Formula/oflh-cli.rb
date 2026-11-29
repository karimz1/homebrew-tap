class OflhCli < Formula
  desc "Find processes using files, directories, and open handles"
  homepage "https://github.com/karimz1/open-file-lock-handle"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v0.9.1/oflh-cli.darwin.arm64"
      sha256 "d42df12b415e2447290dbd8b6eb81489175296522fa796a24e84f11fbe2de750"
    end
    on_intel do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v0.9.1/oflh-cli.darwin.amd64"
      sha256 "5edf495ff3b8d5c288998921c5958c93fb0a64c1beb30e770a7882105aa5a904"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v0.9.1/oflh-cli.linux.arm64"
      sha256 "e6a37e3afef2785182b9b70a2da2189c7a1ebd9ada9f8385167155426a1b90cd"
    end
    on_intel do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v0.9.1/oflh-cli.linux.amd64"
      sha256 "f3cd7dfadfe33f6d336e12850b67ec34cd5611cefb2e4e075765c9d21d335850"
    end
  end

  def install
    bin.install Dir["oflh-cli.*"][0] => "oflh"
  end

  test do
    assert_match "oflh #{version}", shell_output("#{bin}/oflh --version")
  end
end
