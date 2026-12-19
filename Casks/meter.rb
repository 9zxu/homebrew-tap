cask "meter" do
  version "0.0.2"
  sha256 "36d590b6305ff6039be950c1e5de4352c28e7a0a52980416a4515f5eb5127426"

  url "https://github.com/9zxu/meter/releases/download/v#{version}/Meter-#{version}.dmg"
  name "Meter"
  desc "Menu bar monitor for CPU, GPU, memory, storage, network and uptime"
  homepage "https://github.com/9zxu/meter"

  depends_on macos: :sonoma

  app "Meter.app"

  # Ad-hoc signed, not notarized: clear the quarantine flag so Gatekeeper does not block launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Meter.app"]
  end

  uninstall quit: "app.meter.Meter"
end
