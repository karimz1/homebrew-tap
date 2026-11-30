class OflhCli < Formula
  desc "Find processes using files, directories, and open handles"
  homepage "https://github.com/karimz1/open-file-lock-handle"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v1.0.0/oflh-cli.darwin.arm64"
      sha256 "34f7de273b89bad3afc2409ec9bceb6e385f2aceb93bceec966a47e2d3d6e10e"
    end
    on_intel do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v1.0.0/oflh-cli.darwin.amd64"
      sha256 "6e7ff55b3024228c69e14703477e5e0b32f26969436a125293759a71e803333a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v1.0.0/oflh-cli.linux.arm64"
      sha256 "b9c796f40f5a1839cdd99761389687ff81f61bc367e5223935f7057bf8da211b"
    end
    on_intel do
      url "https://github.com/karimz1/open-file-lock-handle/releases/download/v1.0.0/oflh-cli.linux.amd64"
      sha256 "d57618528f49b5a9af2cbfea594c7725a588424d1b60c605800479b4f9d43f27"
    end
  end

  def install
    bin.install Dir["oflh-cli.*"][0] => "oflh"
  end

  test do
    assert_match "oflh #{version}", shell_output("#{bin}/oflh --version")
  end
end
