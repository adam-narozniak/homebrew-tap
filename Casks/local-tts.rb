cask "local-tts" do
  version "0.2.1"
  sha256 "f7a94c76adf758ca03c82b85a88834775de862fef20e6edf6141f36825c3a7ff"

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
