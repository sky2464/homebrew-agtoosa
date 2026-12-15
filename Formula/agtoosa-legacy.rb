# AgToosa legacy (Bash/PowerShell generator, final release v0.3.64).
# Development continues in https://github.com/sky2464/Agtoosa.
# Installs the command as `agtoosa-legacy` so it can sit next to the new agtoosa.

class AgtoosaLegacy < Formula
  desc "Legacy Bash generator for spec-driven agentic AI development (AgToosa v0.3)"
  homepage "https://github.com/sky2464/AgToosa-legacy"
  url "https://github.com/sky2464/AgToosa-legacy/archive/refs/tags/v0.3.64.tar.gz"
  sha256 "494c567772cc69c2060df499f9b813d7d72d8efab25410bcfe993034a1eb42b3"
  license "MIT"

  def install
    libexec.install "agtoosa.sh" => "agtoosa"
    libexec.install "template", "lib"
    (bin/"agtoosa-legacy").write_exec_script libexec/"agtoosa"
  end

  def caveats
    <<~EOS
      This is the legacy Bash AgToosa. The current product lives at
        https://github.com/sky2464/Agtoosa
      Run the legacy generator with:
        agtoosa-legacy
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agtoosa-legacy --version 2>&1")
  end
end
