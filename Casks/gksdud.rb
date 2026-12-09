cask "gksdud" do
  version "2.3.0"
  sha256 "f4fa7e3e1552985b3ebb10e2a871f38f62037a21bfe96c08f496957cf5f7ac8c"

  url "https://github.com/codingnoye/gksdud/releases/download/v#{version}/gksdud-#{version}.zip"
  name "gksdud"
  desc "Korean-English input switching from the menu bar"
  homepage "https://gksdud.noye.dev"

  depends_on macos: :ventura

  app "gksdud.app"

  uninstall quit: "io.gksdud.inputswitch"

  caveats <<~EOS
    Accessibility permission is required for switching on key press.
    If Homebrew cannot quit gksdud, quit it normally to restore keyboard settings.
  EOS
end
