cask "noteban" do
  version "3.5.2"

  on_arm do
    sha256 "5559de06961b4fa0d979cfee8704a5735e2da36606cde242b3ebd704ae273684"

    url "https://github.com/noteban/noteban/releases/download/v#{version}/Noteban_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "6a4efd82095d448d9cd91dbb186de665b689880da675005f8e2617258feb4756"

    url "https://github.com/noteban/noteban/releases/download/v#{version}/Noteban_#{version}_x64.dmg"
  end

  name "Noteban"
  desc "Note-taking app with kanban boards, tags, and AI-powered tag suggestions"
  homepage "https://github.com/noteban/noteban"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Noteban.app"

  zap trash: [
    "~/Library/Application Support/dev.th3a.notes",
    "~/Library/Caches/dev.th3a.notes",
    "~/Library/Preferences/dev.th3a.notes.plist",
    "~/Library/Saved Application State/dev.th3a.notes.savedState",
  ]
end
