# Vertex 3D – zdroje: https://github.com/ottocmdmaster/vertex3D
# Stahuje Vertex3D-macOS.zip z větve install-files; žádný token ani přihlášení není potřeba.
cask "vertex3d" do
  version "1.0.10"
  sha256 :no_check # zip se při každém sestavení v CI vytváří znovu

  url "https://github.com/ottocmdmaster/vertex3D/raw/install-files/Vertex3D-macOS.zip"
  name "Vertex 3D"
  desc "3D modeller with Claude in a side panel"
  homepage "https://github.com/ottocmdmaster/vertex3D"

  depends_on macos: :ventura

  app "Vertex3D.app"

  # appka je podepsaná jen ad-hoc (bez notarizace), proto se odstraní karanténa
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vertex3D.app"]
  end

  zap trash: "~/.vertex3d"
end
