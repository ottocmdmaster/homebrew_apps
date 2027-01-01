# NML – překladač zdrojáků NewGRF pro OpenTTD (příkaz nmlc)
class Nml < Formula
  include Language::Python::Virtualenv

  desc "Compiler for NewGRF Meta Language, used for OpenTTD plugins"
  homepage "https://github.com/OpenTTD/nml"
  url "https://files.pythonhosted.org/packages/b8/8b/f96e308d2f6505039510b5779a6a06a62d868c546c5a5dc758c263da9b7a/nml-0.9.0.tar.gz"
  sha256 "2d42134e68881f5f1ec2a0dd26eb1e93466ee733de8a99fcd6848e85cabdf2ba"
  license "GPL-2.0-or-later"

  depends_on "pillow"
  depends_on "python@3.14"

  resource "ply" do
    url "https://files.pythonhosted.org/packages/e5/69/882ee5c9d017149285cab114ebeab373308ef0f874fcdac9beb90e0ac4da/ply-3.11.tar.gz"
    sha256 "00c7c1aaa88358b9c765b6d3000c6eec0ba42abca5351b095321aef446081da3"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nmlc --version")
  end
end
