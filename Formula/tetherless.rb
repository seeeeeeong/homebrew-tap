class Tetherless < Formula
  desc "Use an Android phone's mobile data on a Mac as app traffic instead of tethering"
  homepage "https://github.com/seeeeeeong/tetherless"
  url "https://github.com/seeeeeeong/tetherless/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "6b672caff8f120f15640c9631ca849a018e93c2a7bd351edf6f9769dfdc2593a"
  license "Apache-2.0"

  depends_on :macos
  depends_on "sing-box"

  def install
    bin.install "mac/tetherless"
    pkgshare.install "mac/config.example"
  end

  def caveats
    <<~EOS
      Install the Tetherless app on the phone from
        https://github.com/seeeeeeong/tetherless/releases
      then run once:
        tetherless setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tetherless version")
  end
end
