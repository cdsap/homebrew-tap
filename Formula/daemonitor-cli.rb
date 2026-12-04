class DaemonitorCli < Formula
  desc "Terminal monitor for local Gradle daemons"
  homepage "https://github.com/cdsap/daemonitor"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.4.0/daemonitor-cli-1.4.0-macos-arm64.zip"
      sha256 "d86399955eeb5b5cbf900b828d1c136abdc3fdbee664f87cbd561c2b847645e2"
    end
    on_intel do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.4.0/daemonitor-cli-1.4.0-macos-x64.zip"
      sha256 "3afb17712760a19047cd839dcb925a870747ea52faa91c6dcfdcc708996e5afa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.4.0/daemonitor-cli-1.4.0-linux-x64.zip"
      sha256 "5a62fd2862ab708c7b34944af0ddba090d459d5d4c9c315ec188bfbda563d381"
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
