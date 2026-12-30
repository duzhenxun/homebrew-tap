cask "popmac" do
  version "1.0.7"
  sha256 "ab5307699c872462f4084af1ad8b3466c0fa1dc54bdd99479830aac83733559d"

  url "https://github.com/duzhenxun/PopMac/releases/download/v#{version}/PopMac-#{version}.dmg",
      verified: "github.com/duzhenxun/PopMac/"
  name "PopMac"
  desc "AI-powered native Mac cleaner, cache, port & startup manager"
  homepage "https://popmac.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "PopMac.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/PopMac.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/PopMac",
    "~/Library/Caches/com.popmac.app",
    "~/Library/HTTPStorages/com.popmac.app",
    "~/Library/Preferences/com.popmac.app.plist",
    "~/Library/Saved Application State/com.popmac.app.savedState",
  ]
end
