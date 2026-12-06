cask "ambrosia" do
  version "0.2.3"
  sha256 "6afc4e782b5d2cdfd766e16e5e27380ca258a36652221e73252a50be5e803292"

  url "https://github.com/kyrielie/ambrosia/releases/download/v#{version}/Ambrosia.dmg"
  name "Ambrosia"
  desc "EPUB library organizer and reader for Calibre libraries"
  homepage "https://github.com/kyrielie/ambrosia"

  depends_on macos: :sequoia

  app "Ambrosia.app"
end
