cask "launcher" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/9zxu/launcher/releases/download/v#{version}/Launcher-#{version}.dmg"
  name "Launcher"
  desc "Keyboard launcher for apps, math, window tiling and clipboard history"
  homepage "https://github.com/9zxu/launcher"

  depends_on macos: :sonoma

  app "Launcher.app"

  # Ad-hoc signed, not notarized: clear the quarantine flag so Gatekeeper does not block launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Launcher.app"]
  end

  uninstall quit: "local.launcher"
end
