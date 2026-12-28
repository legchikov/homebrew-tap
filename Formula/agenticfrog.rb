class Agenticfrog < Formula
  desc "Explore Codex and DeepSeek turn timing and overlap locally"
  homepage "https://github.com/legchikov/homebrew-tap"
  url "https://github.com/legchikov/homebrew-tap/releases/download/v0.1.3/agenticfrog-0.1.3.pyz", using: :nounzip
  sha256 "d5daa93a6783734992d2bb76f1e7a12274001dc6eb6034dfafdfccda481b66d7"

  depends_on :macos
  depends_on "python@3.14"
  depends_on "zstd"

  def install
    libexec.install "agenticfrog-#{version}.pyz" => "agenticfrog.pyz"
    python = formula_opt_bin("python@3.14")/"python3.14"
    (bin/"agenticfrog").write <<~SH
      #!/bin/sh
      exec "#{python}" -ISB "#{opt_libexec}/agenticfrog.pyz" "$@"
    SH
  end

  test do
    assert_equal "Agentic Frog #{version}", shell_output("#{bin}/agenticfrog --version").strip
    assert_match "Usage: agenticfrog", shell_output("#{bin}/agenticfrog --help")
  end
end
