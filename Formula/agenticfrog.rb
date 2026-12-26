class Agenticfrog < Formula
  desc "Explore Codex and DeepSeek turn timing and overlap locally"
  homepage "https://github.com/legchikov/homebrew-tap"
  url "https://github.com/legchikov/homebrew-tap/releases/download/v0.1.0/agenticfrog-0.1.0.pyz", using: :nounzip
  version "0.1.0"
  sha256 "ff313dc820d090f134d725ffea2dc4de61172e017651dcc7fe928fe4e3ca355e"

  depends_on :macos
  depends_on "python@3.14"
  depends_on "zstd"

  def install
    libexec.install "agenticfrog-#{version}.pyz" => "agenticfrog.pyz"
    python = Formula["python@3.14"].opt_bin/"python3.14"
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
