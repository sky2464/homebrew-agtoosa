# AgToosa Homebrew Formula
# This file is maintained in the sky2464/AgToosa repo and mirrored to
# the sky2464/homebrew-agtoosa tap. Release automation should replace
# the branch source with a tagged tarball and concrete sha256 when release
# artifact pinning is enabled.

class Agtoosa < Formula
  desc "Spec-driven agentic AI framework generator for software development"
  homepage "https://github.com/sky2464/AgToosa"
  url "https://github.com/sky2464/AgToosa/archive/refs/tags/v0.3.63.tar.gz"
  sha256 "921b37c931ca79d92c031bdd2480f60f3ce4a6702f54af76504e8194f69a7c7c"
  license "MIT"

  def install
    libexec.install "agtoosa.sh" => "agtoosa"
    libexec.install "template", "lib"
    bin.write_exec_script libexec/"agtoosa"
  end

  def caveats
    <<~EOS
      To scaffold AgToosa into a project, run:
        agtoosa

      On first run you will be prompted for the project path and AI platform.
    EOS
  end

  test do
    output = shell_output("#{bin}/agtoosa --version 2>&1")
    assert_match version.to_s, output
  end
end
