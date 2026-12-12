class DaemonitorCli < Formula
  desc "Terminal monitor for local Gradle daemons"
  homepage "https://github.com/cdsap/daemonitor"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.5.0/daemonitor-cli-1.5.0-macos-arm64.zip"
      sha256 "9624f53d57fed18f066f377971bb3a10ee251183bde5ad1503428b699565ad26"
    end
    on_intel do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.5.0/daemonitor-cli-1.5.0-macos-x64.zip"
      sha256 "cb2dab5a9ba40dc022ee64f7cf6fe731a043a9559180a047360221b2122bfd8b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.5.0/daemonitor-cli-1.5.0-linux-x64.zip"
      sha256 "0cb15aee410b77b20c8dfea1511029a529e675d062d10e76b24d16697462184d"
    end
  end

  def install
    bin.install "bin/daemonitor-cli"
    bin.install "bin/daemonitor-cored"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/daemonitor-cli --help")
    assert_predicate bin/"daemonitor-cored", :exist?
  end
end
