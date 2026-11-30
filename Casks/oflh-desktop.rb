cask "oflh-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0"
  sha256 arm:   "b90f0d98b67a75bc0225aed500a9cb23fcc53019bf9790d8bbe9612f2c1af86d",
         intel: "49780b6c7a885e369459ef4768996faa82d448166bf79fc86caae33911729aeb"

  url "https://github.com/karimz1/open-file-lock-handle/releases/download/v#{version}/oflh-desktop.darwin.#{arch}.dmg"
  name "OFLH Desktop"
  desc "Find processes using files, folders, and local ports"
  homepage "https://github.com/karimz1/open-file-lock-handle"

  depends_on :macos

  app "OFLH Desktop.app"
end
