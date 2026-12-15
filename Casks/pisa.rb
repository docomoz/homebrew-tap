# frozen_string_literal: true

cask "pisa" do
  version "1.0.40"
  sha256 "fffefc6daf79d201f7f9a09aec613b849069fcb478b9ce86fe1a8b96d8373660"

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
