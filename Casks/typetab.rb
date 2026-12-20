cask "typetab" do
  version "1.2.1"
  sha256 "24e72ff4f61afd09044e4b63ad521acbaf5613981c3db82d89c42c92e482eec8"

  url "https://cdn.typetab.app/#{version.major}/TypeTab-#{version}.dmg"
  name "TypeTab"
  desc "On-device autocomplete with LLM-powered ghost text and spelling correction"
  homepage "https://typetab.app/"

  auto_updates true
  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "typetab.app"

  zap trash: [
    "~/Library/Application Support/io.muvon.typetab",
    "~/Library/Caches/io.muvon.typetab",
    "~/Library/Preferences/io.muvon.typetab.plist",
  ]
end
