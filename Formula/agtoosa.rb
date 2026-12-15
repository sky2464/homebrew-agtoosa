# AgToosa: graph-native codebase map and spec-driven workflow for AI coding agents.
# Source: https://github.com/sky2464/Agtoosa (formerly Agtoosa2).
# The original Bash generator is available as `agtoosa-legacy`.

class Agtoosa < Formula
  include Language::Python::Virtualenv

  desc "Graph-native codebase map and spec-driven workflow for AI coding agents"
  homepage "https://github.com/sky2464/Agtoosa"
  url "https://github.com/sky2464/Agtoosa/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "1452dd1240a3c9d25afdb8f1344a8b94c548a1679e38fcb342c8bf0b4d2053b4"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      AgToosa 1.0 is the Python product (formerly Agtoosa2). If you used the
      original Bash generator (v0.3.x), install it next to this one with:
        brew install sky2464/agtoosa/agtoosa-legacy
      and run it as `agtoosa-legacy`.
    EOS
  end

  test do
    assert_match "AgToosa v#{version}", shell_output("#{bin}/agtoosa version")
  end
end
