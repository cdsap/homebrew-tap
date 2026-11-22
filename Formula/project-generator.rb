class ProjectGenerator < Formula
  desc "CLI generating modularized Gradle projects"
  homepage "https://github.com/cdsap/ProjectGenerator"
  url "https://github.com/cdsap/ProjectGenerator/releases/download/v0.7.1/projectGenerator",
      using: :nounzip
  version "0.7.1"
  sha256 "3a6c20f3bccd051e6a0cef586318d55cc4b84dbf580f56eefe3878ad256017a3"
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
