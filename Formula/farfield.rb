# farfield, from https://github.com/Billboard94/farfield.
# Copied from each release's farfield.rb asset.
class Farfield < Formula
  desc "Shows which services talk to the internet, how much, and where"
  homepage "https://nearfield-hq.de/farfield"
  url "https://github.com/Billboard94/farfield/releases/download/v0.1.0/farfield-0.1.0-macos-universal.tar.gz"
  sha256 "b8242dd5996df888903682bcc91ca918b7744e4b03277e7a60d0d748ecb8ef1b"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos

  def install
    bin.install "bin/farfield"
    (share/"farfield").install "share/farfield/asn.bin" if File.exist?("share/farfield/asn.bin")
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      farfield watches without privileges. Silencing services needs Farfield
      Shield, a Network Extension that is not released yet. `farfield doctor`
      shows what is set up.
    EOS
  end

  test do
    assert_match "farfield #{version}", shell_output("#{bin}/farfield --version")
    # P1: the self-check finds no far-field socket of its own.
    assert_match "\"far\": 0", shell_output("#{bin}/farfield doctor --json")
  end
end
