cask "guwen" do
  version "0.0.2"
  sha256 "cabde39bfbc99b51b41f229df8107f519b71fe9b51d9099f1f592d83f6935429"

  url "https://github.com/9zxu/guwen/releases/download/v#{version}/Guwen-#{version}.dmg"
  name "古文筆記"
  desc "Read classical Chinese with stand-off annotations"
  homepage "https://github.com/9zxu/guwen"

  depends_on macos: :sonoma

  app "Guwen.app"

  # Ad-hoc signed, not notarized: clear the quarantine flag so Gatekeeper does not block launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Guwen.app"]
  end

  zap trash: [
    "~/Library/Application Support/Guwen",
    "~/Library/Preferences/app.guwen.Guwen.plist",
  ]
end
