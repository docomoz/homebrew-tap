# frozen_string_literal: true

cask "pisa" do
  version "1.0.45"
  sha256 "34ea6b00bb2cbadb3938aae2c4365b76cc52eaedf869e8ff6101f127dc7c7ad4"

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
