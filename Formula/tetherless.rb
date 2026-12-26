class Tetherless < Formula
  desc "Use an Android phone's mobile data on a computer as app traffic, not tethering"
  homepage "https://github.com/seeeeeeong/tetherless"
  url "https://github.com/seeeeeeong/tetherless/archive/refs/tags/v0.8.1.tar.gz"
  sha256 "2d7fbfbef863a63976ed3b2d781f8b57d80cbb3bba52614cccaa396ca9643a78"
  license "Apache-2.0"

  on_macos do
    on_arm do
      depends_on "sing-box"
    end

    on_intel do
      resource "sing-box" do
        url "https://github.com/SagerNet/sing-box/releases/download/v1.14.10/sing-box-1.14.10-darwin-amd64-legacy-macos-10.13.tar.gz"
        sha256 "109841f166ab98bb6da675db11e2e3dfc158138e352399a447bc9452bec44bec"
      end
    end

    resource "menu-bar-app" do
      url "https://github.com/seeeeeeong/tetherless/releases/download/v0.8.1/Tetherless-macos.zip"
      sha256 "a303960dd039bd90e9a7ab514e864a4dc25c30fbc681314f9d9b2c7132e795f0"
    end
  end

  on_linux do
    depends_on "sing-box"
  end

  def install
    bin.install "cli/tetherless"
    pkgshare.install "cli/config.example"
    return unless OS.mac?

    resource("menu-bar-app").stage { (pkgshare/"Tetherless.app").install Dir["*"] }
    resource("sing-box").stage { pkgshare.install "sing-box" } if Hardware::CPU.intel?
  end

  def caveats
    <<~EOS
      Install the Tetherless app on the phone from
        https://github.com/seeeeeeong/tetherless/releases
      join its hotspot with the app open, then run this once and after every upgrade:
        tetherless auto
      Before uninstalling, turn automatic mode off:
        tetherless manual
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tetherless version")
  end
end
