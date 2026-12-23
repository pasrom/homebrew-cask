cask "meetingtranscriber" do
  version "0.11.0"
  sha256 "81117c93a26b5016b7e150a227eae3524befb91fac07ce2bc6a22132b744e156"

  url "https://github.com/pasrom/meeting-transcriber/releases/download/v#{version}/MeetingTranscriber-#{version}.dmg"
  name "Meeting Transcriber"
  desc "On-device meeting recorder and transcriber"
  homepage "https://meetingtranscriber.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MeetingTranscriber.app"

  uninstall quit: "app.meetingtranscriber"

  zap trash: [
        "~/.meeting-transcriber",
        "~/Library/Application Support/MeetingTranscriber/.rpc-token",
        "~/Library/Application Support/MeetingTranscriber/.secrets",
        "~/Library/Application Support/MeetingTranscriber/app.meetingtranscriber.running",
        "~/Library/Application Support/MeetingTranscriber/huggingface",
        "~/Library/Application Support/MeetingTranscriber/ipc",
        "~/Library/Application Support/MeetingTranscriber/recognition_log.jsonl",
        "~/Library/Application Support/MeetingTranscriber/stage_timing.jsonl",
        "~/Library/Caches/app.meetingtranscriber",
        "~/Library/Caches/com.meetingtranscriber.app",
        "~/Library/HTTPStorages/app.meetingtranscriber",
        "~/Library/HTTPStorages/com.meetingtranscriber.app",
        "~/Library/Logs/MeetingTranscriber",
        "~/Library/Preferences/app.meetingtranscriber.plist",
        "~/Library/Preferences/com.meetingtranscriber.app.plist",
      ],
      rmdir: "~/Library/Application Support/MeetingTranscriber"
end
