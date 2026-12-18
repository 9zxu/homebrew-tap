cask "guwen" do
  version "0.0.1"
  sha256 "30ad37ee2ee5dcee7b6be2c90bd9bfe035209268ffcb1bc7a76706a7aa06dd00"

  url "https://github.com/9zxu/guwen/releases/download/v#{version}/Guwen-#{version}.dmg"
  name "古文筆記"
  desc "Read classical Chinese with stand-off annotations"
  homepage "https://github.com/9zxu/guwen"

  depends_on macos: :sonoma

  app "Guwen.app"

  # Ad-hoc signed, not notarized: clear the quarantine flag so Gatekeeper does not block launch.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Guwen.app"]
  end

  zap trash: [
    "~/Library/Application Support/Guwen",
    "~/Library/Preferences/app.guwen.Guwen.plist",
  ]
end
