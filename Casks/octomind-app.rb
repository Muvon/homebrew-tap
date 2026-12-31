# Written by .github/workflows/update-octomind-desktop.yml at each release of Octomind for Mac.
# Change the template in that workflow, not this file.
cask "octomind-app" do
  version "0.2.0"
  sha256 "ab8e2e6144226b19e35bdf6c6662aed74220e2392b65d22452d56e97e98bde56"

  url "https://cdn.octomind.run/download/octomind-desktop/#{version}/Octomind-#{version}.dmg"
  name "Octomind"
  desc "Runs Octomind agents side by side, with the plan, proof and cost of each task"
  homepage "https://octomind.run/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Octomind.app"

  # ~/.local/share/octomind stays: the octomind command line keeps its data there too.
  zap trash: [
    "~/Library/Application Support/run.octomind.desktop",
    "~/Library/Caches/run.octomind.desktop",
    "~/Library/HTTPStorages/run.octomind.desktop",
    "~/Library/Logs/Octomind",
    "~/Library/Preferences/run.octomind.desktop.plist",
  ]
end
