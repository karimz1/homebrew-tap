class OflhCli < Formula
  desc "Find processes using files, directories, and open handles"
  homepage "https://github.com/karimz1/open-file-lock-handle"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v1.0.1/oflh-cli.darwin.arm64"
      sha256 "31e80b5a2e7a0003fe4ef44935e495f1a54f37546055dc1cfa49a310ffe0d00d"
    end
    on_intel do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v1.0.1/oflh-cli.darwin.amd64"
      sha256 "f17d84697399dfe4dd4ec5dd1941f1336607d3183d113ec644c9d3f12aa361ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v1.0.1/oflh-cli.linux.arm64"
      sha256 "a68bd7a1626a2e75f5c88d4a888ff5744b477b3bb50b38a5386dbbede9cb313c"
    end
    on_intel do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v1.0.1/oflh-cli.linux.amd64"
      sha256 "a4538d5f49459fe4a876323984fb21861e3a3f3a59136534133b3747f0391b56"
    end
  end

  def install
    bin.install Dir["oflh-cli.*"][0] => "oflh"
  end

  test do
    assert_match "oflh #{version}", shell_output("#{bin}/oflh --version")
  end
end
