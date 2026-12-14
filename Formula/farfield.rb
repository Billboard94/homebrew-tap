# farfield, from https://github.com/Billboard94/farfield.
# Copied from each release's farfield.rb asset.
class Farfield < Formula
  desc "Shows which services talk to the internet, how much, and where"
  homepage "https://nearfield-hq.de/farfield"
  url "https://github.com/Billboard94/farfield/releases/download/v0.1.1/farfield-0.1.1-macos-universal.tar.gz"
  sha256 "2edb1eb704fc0375a329ccebb313a5f0eff3211387f641e7711240edfa26cae5"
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
