cask "farfield-shield" do
  version "0.1.3"
  sha256 "ec717fc00bfeb0c934578948e3bfc754fdeb5cd68dba84825655d1974f300a53"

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
