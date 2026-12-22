# farfield, from https://github.com/Billboard94/farfield.
# Copied from each release's farfield.rb asset.
class Farfield < Formula
  desc "Shows which services talk to the internet, how much, and where"
  homepage "https://nearfield-hq.de/farfield"
  url "https://github.com/Billboard94/farfield/releases/download/v0.1.5/farfield-0.1.5-macos-universal.tar.gz"
  sha256 "9c29670dc1ff6fbda4c3d8181600c19e7e7210f933850e7dc73439f9f570bcce"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos

  def install
    bin.install "bin/farfield"
    pkgshare.install "share/farfield/asn.bin" if File.exist?("share/farfield/asn.bin")
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      farfield watches without privileges. Silencing services needs Farfield
      Shield, a Network Extension:
        brew install --cask billboard94/tap/farfield-shield
      then open it once and approve the extension. `farfield doctor` shows
      what is set up.
    EOS
  end

  test do
    assert_match "farfield #{version}", shell_output("#{bin}/farfield --version")
    # P1/M14: the self-check passes — farfield holds no network connections at all.
    assert_match "\"ok\": true", shell_output("#{bin}/farfield doctor --json")
  end
end
