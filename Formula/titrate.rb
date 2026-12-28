class Titrate < Formula
  desc "Tested AI skills that load only when a task needs them"
  homepage "https://invincible2511.github.io/titrate/"
  url "https://files.pythonhosted.org/packages/9f/fb/c18ada8cba289211604fd2114d2261f0ad253e3d6babf33e4d9f99793f4a/titrate_ai-0.9.0.tar.gz"
  sha256 "2e256cf13d15ad1cd005d4ebef7a1ad10a4e9a4b520d1b39b33d4344102e4edc"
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
