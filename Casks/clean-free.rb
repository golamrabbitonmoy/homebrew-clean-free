cask "clean-free" do
  version "0.4.0"
  sha256 "0bf2eadbc4e754e89c02ff2c74b0ed8f33e2d8e005d78dec6f42531baa478e19"

  url "https://github.com/golamrabbitonmoy/clean-free-releases/releases/download/v#{version}/Clean-Free.dmg"
  name "Clean Free"
  desc "Find what's filling your disk and clear what's safe to lose"
  homepage "https://github.com/golamrabbitonmoy/clean-free-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself, so `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
  depends_on :macos

  app "Clean Free.app"

  # Clean Free isn't notarized by Apple. Without Homebrew's "downloaded from
  # the internet" mark macOS opens it straight away, with no "can't be
  # checked" warning. The DMG is signed with the Clean Free certificate and
  # pinned by the sha256 above.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Clean Free.app"],
        must_succeed: false
  end

  uninstall launchctl: "com.local.diskspace.guardian",
            quit:      "com.local.diskspace"

  zap trash: [
    "~/Library/Application Support/com.local.diskspace",
    "~/Library/Caches/com.local.diskspace",
    "~/Library/Saved Application State/com.local.diskspace.savedState",
    "~/Library/WebKit/com.local.diskspace",
  ]
end
