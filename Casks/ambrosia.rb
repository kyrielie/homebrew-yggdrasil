cask "ambrosia" do
  version "0.2.2"
  sha256 "c999ceefa1392056303d886dde234fbcf21a9ec4978345e0e3d7585a25186087"

  url "https://github.com/kyrielie/ambrosia/releases/download/v#{version}/Ambrosia.dmg"
  name "Ambrosia"
  desc "EPUB library organizer and reader for Calibre libraries"
  homepage "https://github.com/kyrielie/ambrosia"

  depends_on macos: :sequoia

  app "Ambrosia.app"
end
