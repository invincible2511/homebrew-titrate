class Titrate < Formula
  desc "Tested AI skills that load only when a task needs them"
  homepage "https://invincible2511.github.io/titrate/"
  url "https://files.pythonhosted.org/packages/7c/98/ec6dcc2e992ccfa780481290454bdc7bf75642566f0ddb3fbaf8f917b271/titrate_ai-0.8.1.tar.gz"
  sha256 "f357dcc46e76fccdcb7d88a296bb938253886a6ae05200156c55ada62bc3c8a1"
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
