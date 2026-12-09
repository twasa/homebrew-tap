cask "rust-file-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.10.1"
  sha256 arm:   "c43fe20edbb6996172d1e0c1e14ef18c269718eefff68676777b41d0dc258ee5",
         intel: "3c0d8ad115e05770bbd4bd7c60c5169361251079789641c66202f05048093278"

  url "https://github.com/twasa/rust_file_manager/releases/download/v#{version}/Rust.File.Manager_#{version}_#{arch}.dmg"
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
