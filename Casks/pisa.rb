# frozen_string_literal: true

cask "pisa" do
  version "1.0.51"
  sha256 "dd46807ee070a9c39515bf0aeee6e117b9d7c750d1a9d1905a9e762a322ea1ab"

  url "https://github.com/docomoz/pisa/releases/download/v#{version}/Pisa-#{version}-arm64.dmg"
  name "Pisa"
  desc "Meeting recorder with local transcription"
  homepage "https://getpisa.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Pisa.app"

  uninstall quit: "com.docomoz.pisa"
end
