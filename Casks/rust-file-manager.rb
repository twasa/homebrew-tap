cask "rust-file-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.12.0"
  sha256 arm:   "723e64a7504215afa761ffd82e1c7bc391eb2043ef859f557cd4b5346394048d",
         intel: "2e1b2ac1fcf70108c0b64835a27a4cb22a867e978f06decebe33df603f6332cc"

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
