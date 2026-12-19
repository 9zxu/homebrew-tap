cask "meter" do
  version "0.0.1"
  sha256 "4e9f9bab11289ed5004b1f09c3501cf6f9254d3592bfa2d30fbc35f305761634"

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
