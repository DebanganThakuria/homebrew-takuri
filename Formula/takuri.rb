# Takuri: a free, local-first novel writing studio in one HTML file.
class Takuri < Formula
  desc "Free, local-first novel writing studio that saves stories as Markdown"
  homepage "https://github.com/DebanganThakuria/takuri"
  url "https://github.com/DebanganThakuria/takuri/releases/download/v1.0.0/Takuri.html"
  sha256 "b34ba823781185e532f9f5c6552e8da2bac5b56ec03bb6e3936016c993854064"
  license "MIT"

  def install
    pkgshare.install "Takuri.html"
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
    EOS
  end

  test do
    assert_match "Takuri", (pkgshare/"Takuri.html").read
    assert_equal "#{opt_pkgshare}/Takuri.html", shell_output("#{bin}/takuri --path").strip
  end
end
