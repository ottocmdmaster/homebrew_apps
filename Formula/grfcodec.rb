# GRFCodec – sestavuje a rozebírá soubory GRF pro OpenTTD
class Grfcodec < Formula
  desc "Encoder and decoder of GRF files for OpenTTD"
  homepage "https://github.com/OpenTTD/grfcodec"
  url "https://github.com/OpenTTD/grfcodec.git",
      revision: "78edf59e9145cb1252432d50385862414914bae2"
  version "6.2.0-14"
  license "GPL-2.0-or-later"

  depends_on "boost" => :build
  depends_on "cmake" => :build
  depends_on "libpng"

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    bin.install "build/grfcodec", "build/nforenum"
  end

  test do
    assert_match "GRFCodec", shell_output("#{bin}/grfcodec -v")
  end
end
