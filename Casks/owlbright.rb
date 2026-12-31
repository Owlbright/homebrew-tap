# frozen_string_literal: true

cask "owlbright" do
  version "0.2.3"
  sha256 "9d8d1bb00f12871ef3d0950b6671e73460f091c6975309033e4c24d4c602124e"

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
    Owlbright isn't notarized by Apple yet, so macOS blocks its first launch.
    To allow it once:
      1. Open Owlbright. When macOS says it can't verify it, click Done.
      2. Open System Settings > Privacy & Security.
      3. Next to "Owlbright was blocked", click Open Anyway and confirm.
    Updates are signed with the same certificate, so Pilot keeps its permissions.
  EOS
end
