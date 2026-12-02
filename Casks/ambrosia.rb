cask "ambrosia" do
  version "0.2.3"
  sha256 "ace490d0b53dc0ca0dc33d00ee21e5351d0384571f41308a28913df112811b6e"

  url "https://github.com/kyrielie/ambrosia/releases/download/v#{version}/Ambrosia.dmg"
  name "Ambrosia"
  desc "EPUB library organizer and reader for Calibre libraries"
  homepage "https://github.com/kyrielie/ambrosia"

  depends_on macos: :sequoia

  app "Ambrosia.app"
end
