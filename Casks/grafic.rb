# GRaFic – zdroje: https://github.com/ottocmdmaster/GRaFic
# Verzi a otisk doplňuje workflow `verze` podle posledního vydání.
cask "grafic" do
  version "1.0.1"
  sha256 :no_check

  url "https://github.com/ottocmdmaster/GRaFic/releases/download/v#{version}/GRaFic-macOS.zip"
  name "GRaFic"
  desc "Editor of GRF plugins for OpenTTD with Claude or Codex in a side panel"
  homepage "https://github.com/ottocmdmaster/GRaFic"

  depends_on formula: ["ottocmdmaster/apps/grfcodec", "ottocmdmaster/apps/nml"]
  depends_on macos: :sonoma

  app "GRaFic.app"

  # appka je podepsaná jen ad-hoc (bez notarizace), proto se odstraní karanténa
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/GRaFic.app"]
  end

  zap trash: [
    "~/.grafic",
    "~/Library/Preferences/cz.otto.grafic.plist",
  ]
end
