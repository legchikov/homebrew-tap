class Agenticfrog < Formula
  desc "Explore Codex and DeepSeek turn timing and overlap locally"
  homepage "https://github.com/legchikov/homebrew-tap"
  url "https://github.com/legchikov/homebrew-tap/releases/download/v0.1.1/agenticfrog-0.1.1.pyz", using: :nounzip
  sha256 "019b4e1977cc3592885b24b7d94aa9f8924369d3dd23a01947259fa1276a1d18"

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
