class ProjectGenerator < Formula
  desc "CLI generating modularized Gradle projects"
  homepage "https://github.com/cdsap/ProjectGenerator"
  url "https://github.com/cdsap/ProjectGenerator/releases/download/v0.7.2/projectGenerator",
      using: :nounzip
  version "0.7.2"
  sha256 "dae88f7c08b13b90f0ca3c74802fa7ac0f8a4959c8bdba1d9355db8920e0372b"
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
