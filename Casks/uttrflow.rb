cask "uttrflow" do
  version "26.1214.0"
  sha256 "aff807cd350dfda806ba3c0e9f11bdb77b383219537bfaab7b13212769ec7f48"

  url "https://github.com/uttrflow/releases/releases/download/v#{version}/Uttrflow.dmg"
  name "Uttrflow"
  desc "Voice dictation and clipboard manager that runs on your own machine"
  homepage "https://uttrflow.com/"

  livecheck do
    url "https://raw.githubusercontent.com/uttrflow/releases/main/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  # Sparkle is compiled in and checks on its own schedule, so `brew upgrade` should
  # not fight it for control of the installed copy.
  auto_updates true
  depends_on macos: :tahoe

  app "Uttrflow.app"

  zap trash: [
    "~/Library/Application Support/Uttrflow",
    "~/Library/Caches/com.uttrflow.Uttrflow",
    "~/Library/Preferences/com.uttrflow.Uttrflow.plist",
  ]

  caveats <<~EOS
    This build is not notarised by Apple, so macOS quarantines it and will say the
    app is damaged. It is not. Clear the flag once, after installing:

      xattr -dr com.apple.quarantine "#{appdir}/Uttrflow.app"

    Homebrew always applies quarantine and no longer offers a way to skip it, so this
    step is needed however the app is installed. It goes away once the app is signed
    with a Developer ID and notarised.
  EOS
end
