class Tetherless < Formula
  desc "Use an Android phone's mobile data on a computer as app traffic, not tethering"
  homepage "https://github.com/seeeeeeong/tetherless"
  url "https://github.com/seeeeeeong/tetherless/archive/refs/tags/v0.8.2.tar.gz"
  sha256 "cfbb805c25a21234765461abe7e4f01c6ae505359fa448f234e12ffeddef86aa"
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
      url "https://github.com/seeeeeeong/tetherless/releases/download/v0.8.2/Tetherless-macos.zip"
      sha256 "587769ca61df6849f77ba7d45d250c15e0846fbc40eb96ce16adf67399637987"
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
