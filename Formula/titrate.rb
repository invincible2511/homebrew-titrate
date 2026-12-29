class Titrate < Formula
  desc "Tested AI skills that load only when a task needs them"
  homepage "https://invincible2511.github.io/titrate/"
  url "https://files.pythonhosted.org/packages/4c/87/e8d5277c887f596a457302d567265103c0d3da53be95a88e4c484a913046/titrate_ai-0.10.0.tar.gz"
  sha256 "1061dc608b44f6e175e8253c77404986376210d7abc213773eff0b4f2bc4cef7"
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
