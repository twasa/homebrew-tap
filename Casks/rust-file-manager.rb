cask "rust-file-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.17.0"
  sha256 arm:   "a444b5eed25a988c29d5f1020232ffe874a81c0097d23b06075352c1f057abc4",
         intel: "b37b2e78e118fc168dacd5cf4035163da6d117f44ab1853369b6c17f0f3755b4"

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
