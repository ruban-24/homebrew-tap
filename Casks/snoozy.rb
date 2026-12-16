cask "snoozy" do
  version "2.0.1"
  sha256 "4279ab42ee4b7f5ec137b043a70a17913dd06df4d53d1f7b1721d9d396215115"

  url "https://github.com/ruban-24/snoozy/releases/download/v#{version}/Snoozy-#{version}.dmg"
  name "Snoozy"
  desc "Robot pet that prevents sleep while coding agents work"
  homepage "https://github.com/ruban-24/snoozy"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Snoozy.app"
  binary "#{appdir}/Snoozy.app/Contents/Helpers/snoozy"

  uninstall quit:   "com.ruban24.snoozy",
            script: {
              executable:   "/bin/sh",
              args:         [
                "-c",
                '[ -x "$1" ] || exit 0; s=$("$1" --prepare-update) || exit 0; ' \
                'case $s in *registered*) "$1" --unregister-daemon ;; esac',
                "sh",
                "#{appdir}/Snoozy.app/Contents/MacOS/Snoozy",
              ],
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Application Support/Snoozy",
    "~/Library/Caches/com.ruban24.snoozy",
    "~/Library/Preferences/com.ruban24.snoozy.plist",
  ]

  caveats <<~EOS
    Snoozy must run from /Applications/Snoozy.app.
    To remove its agent hooks, use Settings → About → Uninstall Snoozy….
  EOS
end
