cask "farfield-shield" do
  version "0.1.5"
  sha256 "09f1902c6d8b08f2903033eb9ea346098480f8ebcf2ae2cf1a8f92fcb8e3bf86"

  url "https://github.com/Billboard94/farfield/releases/download/v#{version}/FarfieldShield-#{version}.zip"
  name "Farfield Shield"
  desc "Network Extension that lets farfield silence services and block destinations"
  homepage "https://nearfield-hq.de/farfield"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "FarfieldShield.app"

  uninstall launchctl: "com.nearfield.farfield.shield.bridge",
            quit:      "com.nearfield.farfield.shield"

  zap delete: "/Library/Application Support/Farfield Shield",
      trash:  "~/Library/Application Support/farfield/shield.sock"

  caveats <<~EOS
    Open Farfield Shield once and approve its extension in System Settings.
    After an upgrade, open it again so macOS switches to the new extension.

    Before `brew uninstall`, press Uninstall in the app, so the filter and
    its rules are removed with it.
  EOS
end
