cask "ambrosia" do
  version "0.2.4"
  sha256 "c9ef5f777e8965a908fbbc9d65df233b28bb778b361524c7c6d5adfc62ad2760"

  url "https://github.com/kyrielie/ambrosia/releases/download/v#{version}/Ambrosia.dmg"
  name "Ambrosia"
  desc "EPUB library organizer and reader for Calibre libraries"
  homepage "https://github.com/kyrielie/ambrosia"

  depends_on macos: :sequoia

  app "Ambrosia.app"

  postflight do
    # Ad-hoc signed builds are quarantined by Homebrew, which blocks pkd/chronod
    # from registering AmbrosiaWidgets.appex in the macOS Widget Gallery.
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Ambrosia.app"],
                   sudo: false,
                   must_succeed: false,
                   print_stderr: false

    system_command "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister",
                   args: ["-f", "#{appdir}/Ambrosia.app"],
                   sudo: false,
                   must_succeed: false

    widget_appex = "#{appdir}/Ambrosia.app/Contents/PlugIns/AmbrosiaWidgets.appex"
    if File.exist?(widget_appex)
      system_command "/usr/bin/pluginkit",
                     args: ["-a", widget_appex],
                     sudo: false,
                     must_succeed: false
    end
  end
end
