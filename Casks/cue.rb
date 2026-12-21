cask "cue" do
  version "0.0.1"
  sha256 "c811fa250a10aa293018a517db8f896a815f41ff75a08652429bd5ec945e6068"

  url "https://github.com/nijaru/cue/releases/download/v#{version}/Cue-#{version}-macos-arm64.zip"
  name "Cue"
  desc "Offline dictation and audio transcription"
  homepage "https://github.com/nijaru/cue"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Cue.app"
  binary "#{appdir}/Cue.app/Contents/Helpers/cue"
end
