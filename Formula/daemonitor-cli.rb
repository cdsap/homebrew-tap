class DaemonitorCli < Formula
  desc "Terminal monitor for local Gradle daemons"
  homepage "https://github.com/cdsap/daemonitor"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.3.3/daemonitor-cli-1.3.3-macos-arm64.zip"
      sha256 "93d6f989d2a282810a297ca8f13fe5fea8a6a2cbd6a93ed4e231469484b94dba"
    end
    on_intel do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.3.3/daemonitor-cli-1.3.3-macos-x64.zip"
      sha256 "86aef9a5977264f1ec88b0a55dfdd9e5afad25ca86ef50012879fd70d30cda2b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.3.3/daemonitor-cli-1.3.3-linux-x64.zip"
      sha256 "b9d90998c410f5dabb71c66039fcde962c9de4ac8d28f472fb47c4ebd9b62c7b"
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
