cask "oflh-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.1"
  sha256 arm:   "b80cd4ad4e3df30da077430da457baeb180209f49f336c2b2566f310be8d3100",
         intel: "715c227d90667b7541aaab1fc891c19c373b7b370ee1e9c6ccfe512fb57ba636"

  url "https://github.com/karimz1/open-file-lock-handle/releases/download/v#{version}/oflh-desktop.darwin.#{arch}.dmg"
  name "OFLH Desktop"
  desc "Find processes using files, folders, and local ports"
  homepage "https://github.com/karimz1/open-file-lock-handle"

  depends_on :macos

  app "OFLH Desktop.app"
end
