# frozen_string_literal: true

cask "owlbright" do
  version "0.3.1"
  sha256 "d99e2f4d82a68c3eae47d5a036c850e99dd740dbc4d3e1b33a7647827ec31533"

  url "https://github.com/Owlbright/owlbright/releases/download/v#{version}/Owlbright-#{version}-arm64.zip"
  name "Owlbright"
  desc "Chat with local AI models and let them use your apps"
  homepage "https://owlbright.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Owlbright.app"

  uninstall launchctl: "io.owlbright.login",
            quit:      [
              "io.owlbright.app",
              "io.owlbright.pilot",
            ],
            delete:    "~/Library/LaunchAgents/io.owlbright.login.plist"

  zap trash: [
    "~/Applications/Owlbright Pilot.app",
    "~/Library/Application Support/Owlbright",
    "~/Library/Caches/io.owlbright.app",
    "~/Library/HTTPStorages/io.owlbright.app",
    "~/Library/Preferences/io.owlbright.app.plist",
    "~/Library/Preferences/io.owlbright.pilot.plist",
    "~/Library/Saved Application State/io.owlbright.app.savedState",
    "~/Library/WebKit/io.owlbright.app",
  ]

  caveats <<~EOS
    Owlbright is signed and notarized by Apple.
    If you used a version before 0.3.1, macOS asks for Pilot's permissions
    once more after this update, because the signature changed.
  EOS
end
