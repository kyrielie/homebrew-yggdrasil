cask "ambrosia" do
  version "0.2.4"
  sha256 "c9ef5f777e8965a908fbbc9d65df233b28bb778b361524c7c6d5adfc62ad2760"

  url "https://github.com/kyrielie/ambrosia/releases/download/v#{version}/Ambrosia.dmg"
  name "Ambrosia"
  desc "EPUB library organizer and reader for Calibre libraries"
  homepage "https://github.com/kyrielie/ambrosia"

  depends_on macos: :sequoia

  app "Ambrosia.app"
end
