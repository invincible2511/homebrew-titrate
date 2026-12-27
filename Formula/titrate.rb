class Titrate < Formula
  desc "Tested AI skills that load only when a task needs them"
  homepage "https://invincible2511.github.io/titrate/"
  url "https://files.pythonhosted.org/packages/5d/a7/eb56cbbafbbf981f4195da299a3daa44e1c376e07c62dd7b4f50ac254909/titrate_ai-0.8.0.tar.gz"
  sha256 "53e389d92232afb15719cd4dd6d07ec031b651821e48fe7ca8f087b6cfd2db32"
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
