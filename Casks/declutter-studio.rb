cask "declutter-studio" do
  version "0.0.2"
  sha256 "5638de86001bbad6276a3966b538a252b840474d70730c1cde4eb7a59f852ee6"

  url "https://github.com/9zxu/declutter-studio-mac/releases/download/v#{version}/DeclutterStudio-#{version}.dmg"
  name "Declutter Studio"
  desc "Box and classify household items in photos with local models"
  homepage "https://github.com/9zxu/declutter-studio-mac"

  depends_on arch: :arm64
  # Runs the bundled local model service.
  depends_on formula: "uv"
  depends_on macos: :tahoe

  app "DeclutterStudio.app"

  # Ad-hoc signed, not notarized: clear the quarantine flag so Gatekeeper does not block launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/DeclutterStudio.app"]
  end

  zap trash: [
    "~/Library/Application Support/DeclutterStudioMac",
    "~/Library/Logs/DeclutterStudio",
    "~/Library/Preferences/app.declutterstudio.DeclutterStudio.plist",
  ]
end
