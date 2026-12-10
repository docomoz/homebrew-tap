# frozen_string_literal: true

cask "pisa" do
  version "1.0.3"
  sha256 "aad1fce1930c89040b4869dfef94e3b9d6d10caf979ec84abf9a22eef3a743ed"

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
