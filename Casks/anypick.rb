cask "anypick" do
  version "1.2.3"
  sha256 "0b8ceda0deeed784feddb18e0189609ba32a316438bf456206940a7e7ae04a7a"

  url "https://github.com/outof0/anypick/releases/download/v1.2.3/AnyPick-macos-universal.zip"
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
