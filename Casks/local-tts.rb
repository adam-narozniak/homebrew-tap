cask "local-tts" do
  version "0.2.0"
  sha256 "cbebc0ef4ad0ff82ab89c31828e88ef78467c66e0fa470c7b16ef8c342ba5608"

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
