class Titrate < Formula
  desc "Tested AI skills that load only when a task needs them"
  homepage "https://invincible2511.github.io/titrate/"
  url "https://files.pythonhosted.org/packages/f1/70/b3c93d948ab9132fb18c70ec72ff328ebce8616fb8920e553d19d77d8d71/titrate_ai-0.7.0.tar.gz"
  sha256 "70df8d6aa0c1b0f557e85a9e45128fc30490f6e6e48449e9e4a646ba0a7f4e3f"
  license "MIT"

  depends_on "uv"

  # A thin launcher: uv runs the titrate-ai release of this formula's version, so the skills and router are the
  # same as on PyPI and nothing is built here.
  def install
    (bin/"titrate").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("uv")}/uvx" --from "titrate-ai[mcp]==#{version}" titrate "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/titrate --version")
  end
end
