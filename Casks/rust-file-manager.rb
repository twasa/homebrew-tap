cask "rust-file-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.1"
  sha256 arm:   "db9261e83efe7bf122dd45ea272baa9a4e228e651348c73a7e74a3070ef3bf85",
         intel: "9b4022279e7ab943f0388acd1c23db4da73d03a499923aea57d510ae9e964eac"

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
