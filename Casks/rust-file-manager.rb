cask "rust-file-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.20.0"
  sha256 arm:   "75a2a0692136862db07083d81144fcc6bea432cbb6e7026e6458413da4c493bb",
         intel: "eb6482222adb48c7a15645f3b687196b849c1f4961ee83378f3b43e58e0b609f"

  url "https://github.com/twasa/rust_file_manager/releases/download/v#{version}/Rust.File.Manager_#{version}_macos_#{arch}.dmg"
  name "Rust File Manager"
  desc "Cross-platform high-performance file manager built with Rust and Tauri 2"
  homepage "https://github.com/twasa/rust_file_manager"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Rust File Manager.app"

  zap trash: [
    "~/Library/Application Support/io.github.twasa.rustfilemanager",
    "~/Library/Caches/io.github.twasa.rustfilemanager",
    "~/Library/Preferences/io.github.twasa.rustfilemanager.plist",
    "~/Library/Saved Application State/io.github.twasa.rustfilemanager.savedState",
  ]

  caveats <<~EOS
    Rust File Manager is currently not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks opening the app, install with --no-quarantine or run:
      xattr -cr "/Applications/Rust File Manager.app"
  EOS
end
