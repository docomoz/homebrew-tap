# frozen_string_literal: true

cask "pisa" do
  version "1.0.38"
  sha256 "5954792193e6bb346e621bfc6c5fb1709d0d4ceffea85c5b3366d4deef6adb32"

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
