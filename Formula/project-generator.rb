class ProjectGenerator < Formula
  desc "CLI generating modularized Gradle projects"
  homepage "https://github.com/cdsap/ProjectGenerator"
  url "https://github.com/cdsap/ProjectGenerator/releases/download/v0.7.2/projectGenerator",
      using: :nounzip
  version "0.7.2"
  revision 1
  sha256 "af012ccb9d77d0b7aec2c35685c79c65377e15a5e880de4c0f3c35373710b950"
  license "MIT"

  depends_on "openjdk"

  def install
    libexec.install "projectGenerator"
    chmod 0755, libexec/"projectGenerator"
    env = Language::Java.overridable_java_home_env
    env["PATH"] = "#{formula_opt_bin("openjdk")}:$PATH"
    (bin/"projectGenerator").write_env_script libexec/"projectGenerator", env
  end

  test do
    assert_match "Usage", shell_output("#{bin}/projectGenerator --help")
  end
end
