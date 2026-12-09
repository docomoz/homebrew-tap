# frozen_string_literal: true

cask "pisa" do
  version "1.0.0"
  sha256 "117e1b7a24cdc07ef537cbde466a582e2adaf10ca3741c7ee736361d0a60f3c8"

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
