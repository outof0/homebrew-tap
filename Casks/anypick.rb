cask "anypick" do
  version "1.2.4"
  sha256 "a41fbd9940e2c918d9d018e6f34294996ca5c470638a1f75e99b44edd3ce8a86"

  url "https://github.com/outof0/anypick/releases/download/v1.2.4/AnyPick-macos-universal.zip"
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
