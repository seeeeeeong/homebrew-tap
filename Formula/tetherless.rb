class Tetherless < Formula
  desc "Use an Android phone's mobile data on a computer as app traffic, not tethering"
  homepage "https://github.com/seeeeeeong/tetherless"
  url "https://github.com/seeeeeeong/tetherless/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "61c10a0758c879ad9bd9a19cb4c56836234f7e88a20ab83c868367fbbb91b3b8"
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
      Before uninstalling, turn automatic mode off:
        tetherless manual
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tetherless version")
  end
end
