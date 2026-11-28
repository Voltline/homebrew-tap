class Simlease < Formula
  desc "Lease iOS simulators and devices to concurrent AI agents and scripts"
  homepage "https://github.com/Voltline/simlease"
  url "https://github.com/Voltline/simlease/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d9c6e024e78abe01a7c84bba9f8d70cfa72ce535dd0178356fd8db152a52f9c1"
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
