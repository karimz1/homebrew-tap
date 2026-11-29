cask "oflh-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.1"
  sha256 arm:   "68c4310743d6b6a3f533128ce19809e4214cf9b8df16ad9844607c0b6547ff3c",
         intel: "d56601c1b03edc585d522aa9ddcbc06aaace8efa1e0fe52e602cce59bd5e8824"

  url "https://github.com/karimz1/open-file-lock-handle/releases/download/v#{version}/oflh-desktop.darwin.#{arch}.dmg"
  name "OFLH Desktop"
  desc "Find processes using files, folders, and local ports"
  homepage "https://github.com/karimz1/open-file-lock-handle"

  depends_on :macos

  app "OFLH Desktop.app"
end
