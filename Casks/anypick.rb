cask "anypick" do
  version "1.3.0"
  sha256 "0333d44d0a792059e5b237b7b9e0f48c1765bd70219b0b114474053daabb1d03"

  url "https://github.com/outof0/anypick/releases/download/v1.3.0/AnyPick-macos-universal.zip"
  name "AnyPick"
  desc "Native account and proxy manager for AI coding clients"
  homepage "https://github.com/outof0/anypick"

  app "AnyPick.app"

  caveats do
    <<~EOS
      AnyPick is not notarized. The first time you open it, right-click
      AnyPick.app and choose Open, or go to System Settings → Privacy & Security
      and choose Open Anyway. You can also remove the quarantine flag with:

        /usr/bin/xattr -dr com.apple.quarantine /Applications/AnyPick.app
    EOS
  end
end
