# farfield, from https://github.com/Billboard94/farfield (`brew install billboard94/tap/farfield`).
# Copied from each release's farfield.rb asset (seal.yml fills in `version` and `sha256`).
class Farfield < Formula
  desc "Shows which services talk to the internet, and lets you silence them"
  homepage "https://nearfield-hq.de/farfield"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/Billboard94/farfield/releases/download/v#{version}/farfield-#{version}-macos-universal.tar.gz"
    sha256 "b8242dd5996df888903682bcc91ca918b7744e4b03277e7a60d0d748ecb8ef1b"
  end

  def install
    bin.install "bin/farfield"
    (share/"farfield").install "share/farfield/asn.bin" if File.exist?("share/farfield/asn.bin")
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      farfield watches without privileges. To silence services, install
      Farfield Shield (a separate, notarised app) and run `farfield doctor`.
    EOS
  end

  test do
    assert_match "farfield #{version}", shell_output("#{bin}/farfield --version")
    # P1: the self-check finds no far-field socket of its own.
    assert_match "\"far\": 0", shell_output("#{bin}/farfield doctor --json")
  end
end
