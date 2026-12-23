# Takuri: a free, local-first novel writing studio in one HTML file.
class Takuri < Formula
  desc "Free, local-first novel writing studio that saves stories as Markdown"
  homepage "https://github.com/DebanganThakuria/takuri"
  url "https://github.com/DebanganThakuria/takuri/releases/download/v1.1.0/Takuri.html"
  sha256 "abe1bab60c5c6c84e73bfdfba2cfc2c9ef522cb5c866265bd0de66a0f2da9f52"
  license "MIT"

  depends_on "node"

  resource "takuri-mcp" do
    url "https://github.com/DebanganThakuria/takuri/releases/download/v1.1.0/takuri-mcp.mjs"
    sha256 "c8805c4a0ff0bcd834b783ca0d3ec8b371596e645398da3486c61a912d462490"
  end

  def install
    pkgshare.install "Takuri.html"
    resource("takuri-mcp").stage { libexec.install "takuri-mcp.mjs" }
    (bin/"takuri-mcp").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("node")}/node" "#{opt_libexec}/takuri-mcp.mjs" "$@"
    SH
    (bin/"takuri").write <<~SH
      #!/bin/bash
      # Opens Takuri in a Chromium browser: saving to a folder needs the File System Access API.
      set -euo pipefail
      page="#{opt_pkgshare}/Takuri.html"
      if [[ "${1:-}" == "--path" ]]; then echo "$page"; exit 0; fi
      if [[ "$(uname)" == "Darwin" ]]; then
        for app in "Google Chrome" "Microsoft Edge" "Brave Browser" "Arc" "Vivaldi" "Chromium"; do
          if open -Ra "$app" 2>/dev/null; then exec open -a "$app" "$page"; fi
        done
      else
        for b in google-chrome google-chrome-stable microsoft-edge brave-browser vivaldi chromium chromium-browser; do
          if command -v "$b" >/dev/null; then exec "$b" "$page"; fi
        done
      fi
      echo "Takuri needs Chrome, Edge or another Chromium browser to save stories to disk." >&2
      echo "Open this file in one: $page" >&2
      exit 1
    SH
  end

  def caveats
    <<~EOS
      Run `takuri` to open it in Chrome, Edge or another Chromium browser.
      Your stories are saved as Markdown in a folder you choose on first launch.

      To connect an AI app as your assistant, run `takuri-mcp pair` and follow
      Settings > Assistant in Takuri.
    EOS
  end

  test do
    assert_match "Takuri", (pkgshare/"Takuri.html").read
    assert_equal "#{opt_pkgshare}/Takuri.html", shell_output("#{bin}/takuri --path").strip
    ENV["XDG_CONFIG_HOME"] = testpath
    assert_match(/(\h{4}-){7}\h{4}/, shell_output("#{bin}/takuri-mcp pair"))
  end
end
