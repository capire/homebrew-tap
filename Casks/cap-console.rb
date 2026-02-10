cask "cap-console" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin"

  version "1.3.0"
  sha256 arm:          "a510b6af72ca6f072aaca4069e19aa639f763f326e3235c7bc4b6eb698adf17b",
         intel:        "2e09f83516a52240d94a43bbf3e4a3c9f8bd90bbf0a7d364e0eec9bdaa0d7a19"

  url "https://cap-console-updater.cfapps.eu10-005.hana.ondemand.com/#{arch}-cap-console.dmg",
    verified: "cap-console-updater.cfapps.eu10-005.hana.ondemand.com"
  name "CAP Console"
  desc "Your friendly helper tool for CAP development."
  homepage "https://cap.cloud.sap/docs/tools/console"

  livecheck do
    url "https://cap-console-updater.cfapps.eu10-005.hana.ondemand.com/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true

  app "CAP Console.app"

  zap trash: [
    "~/Library/Application Support/CAP Console",
    "~/Library/Caches/capconsole-updater",
    "~/Library/Logs/CAP Console",
  ]

  caveats do
    license "https://tools.hana.ondemand.com/developer-license-3_1.txt"
  end
end
