# frozen_string_literal: true

cask "pisa" do
  version "1.0.27"
  sha256 "4cb2985c0dc1c09fd12f3c8cc4f0ce03230b83d342b3fd92c8f3c53135f7870c"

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
