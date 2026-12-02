class Simlease < Formula
  desc "Lease iOS simulators and devices to concurrent AI agents and scripts"
  homepage "https://github.com/Voltline/simlease"
  url "https://github.com/Voltline/simlease/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "9dc44edf4a79348daa7a28a90b5716cf93fc3b830b30cd76e444fb5c4b076fb7"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on :macos

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/simlease"
  end

  def caveats
    <<~EOS
      simslim is optional. Install it to run slim clones and fit more simulators:
        brew install mobai-app/tap/simslim

      The configuration file is optional:
        ~/Library/Application Support/simlease/config.json
      Set SIMLEASE_HOME to use another directory.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/simlease --version").strip
    assert_match "USAGE", shell_output("#{bin}/simlease --help")
  end
end
