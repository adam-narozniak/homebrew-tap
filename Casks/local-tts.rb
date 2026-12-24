cask "local-tts" do
  version "0.1.0"
  sha256 "e6f5431fc8333cfa79f2c2bced7d2ac2370e8b4a97c7875959e7cf2679fdcc9e"

  url "https://github.com/adam-narozniak/local-tts-with-highlighting-for-ai-agents/releases/download/v#{version}/Local-TTS-#{version}-arm64.dmg"
  name "Local TTS"
  desc "Offline text-to-speech with synchronized word highlighting for AI agent apps"
  homepage "https://github.com/adam-narozniak/local-tts-with-highlighting-for-ai-agents"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Local TTS.app"

  zap trash: [
    "~/Library/Caches/com.usefulfirst.local-tts-macos",
    "~/Library/HTTPStorages/com.usefulfirst.local-tts-macos",
    "~/Library/Preferences/com.usefulfirst.local-tts-macos.plist",
  ]
end
