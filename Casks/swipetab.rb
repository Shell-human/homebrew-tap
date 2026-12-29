cask "swipetab" do
  version "2.1"
  sha256 "1c6c71f5bb7f6faf3fcaba5ea0f458d020496977c350b791a74088f52daea10c"

  url "https://github.com/Shell-human/SwipeTab/releases/download/v#{version}/SwipeTab.dmg"
  name "SwipeTab"
  desc "Switch non-full-screen macOS apps with a three-finger trackpad swipe"
  homepage "https://github.com/Shell-human/SwipeTab"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "SwipeTab.app"

  zap trash: [
    "~/Library/Preferences/shellhuman.SwipeTab.plist",
  ]

  caveats <<~EOS
    SwipeTab is ad-hoc signed. If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/SwipeTab.app
    or click "Open Anyway" in System Settings → Privacy & Security.

    SwipeTab also requires Accessibility access in:
      System Settings → Privacy & Security → Accessibility
  EOS
end
