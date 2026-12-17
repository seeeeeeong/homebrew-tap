class Tetherless < Formula
  desc "Use an Android phone's mobile data on a computer as app traffic, not tethering"
  homepage "https://github.com/seeeeeeong/tetherless"
  url "https://github.com/seeeeeeong/tetherless/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "0a90b125f8fe720bd3af0e56f6c0d510ab36eb1bfc2e1435efa86565d18bdbcf"
  license "Apache-2.0"

  depends_on "sing-box"

  def install
    bin.install "cli/tetherless"
    pkgshare.install "cli/config.example"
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
