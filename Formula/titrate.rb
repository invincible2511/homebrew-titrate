class Titrate < Formula
  desc "Tested AI skills that load only when a task needs them"
  homepage "https://invincible2511.github.io/titrate/"
  url "https://files.pythonhosted.org/packages/39/a6/0aa81666b718fe4cd9c41b17457eece867f3a2deb04fa95e3f12dd74bd87/titrate_ai-0.11.0.tar.gz"
  sha256 "161e1668a860d915c391a41c594e4e138061abbe387c23bfd91eed4b7eb3241e"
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
