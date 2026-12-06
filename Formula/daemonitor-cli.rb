class DaemonitorCli < Formula
  desc "Terminal monitor for local Gradle daemons"
  homepage "https://github.com/cdsap/daemonitor"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.4.1/daemonitor-cli-1.4.1-macos-arm64.zip"
      sha256 "0cac27a8ad517436a56bb1ef9a59ad19917dc6e7f48d45e42a5a14af2297c165"
    end
    on_intel do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.4.1/daemonitor-cli-1.4.1-macos-x64.zip"
      sha256 "0d124c64f901096bca95cae3e76eee2f903d89331c12b9b7f3e0d87bfb2b7094"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cdsap/daemonitor/releases/download/v1.4.1/daemonitor-cli-1.4.1-linux-x64.zip"
      sha256 "3fa38b7abfd644ff212f08cdbd59f3e09eb882b49f2fbeff8637e45622f3a31b"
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
