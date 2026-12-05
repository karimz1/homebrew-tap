class DupsterCli < Formula
  desc "Duplicate file finder with an interactive terminal UI"
  homepage "https://github.com/karimz1/dupster"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.0/dupster-darwin-arm64"
      sha256 "357c65daf582c296ff59abf4df92fe8263f86d377a55c483ed4f0a332d102910"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.0/dupster-darwin-amd64"
      sha256 "c34e01cb10c4df3ab38dbd17eac64c19f8daf55851c60336b3bd02974c80d6c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.0/dupster-linux-arm64"
      sha256 "596eb42bfbb050b6315a006f02cb43b0d610b246facf115e36915825ffdffe4c"
    end
    on_intel do
      url "https://github.com/karimz1/dupster/releases/download/v1.2.0/dupster-linux-amd64"
      sha256 "1b8ab3eb79ba7246bd7c2aef4e3f1611dc3a72e5e1fc9422573d73f11b456047"
    end
  end

  def install
    bin.install Dir["dupster-*"].fetch(0) => "dupster"
  end

  test do
    assert_match "Dupster", shell_output("#{bin}/dupster --help")
  end
end
