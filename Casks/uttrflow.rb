cask "uttrflow" do
  version "0.4.0"
  sha256 "ba1ff7d46201343c6a5379fb1bb04e1fc62bec5512dceb60c7d1ad5ce138c848"

  # The tag carries the build's commit because this image is not notarised, and
  # Scripts/publish.sh refuses to give an unnotarised build a bare version tag —
  # that tag belongs to the notarised release of the same version, whenever it exists.
  url "https://github.com/uttrflow/releases/releases/download/v#{version}-test.90a5262/Uttrflow.dmg",
      verified: "github.com/uttrflow/releases/"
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
  depends_on macos: ">= :tahoe"

  app "Uttrflow.app"

  caveats <<~EOS
    This build is not notarised by Apple, so macOS quarantines it and will say the
    app is damaged. It is not. Clear the flag once, after installing:

      xattr -dr com.apple.quarantine "#{appdir}/Uttrflow.app"

    Homebrew always applies quarantine and no longer offers a way to skip it, so this
    step is needed however the app is installed. It goes away once the app is signed
    with a Developer ID and notarised.
  EOS

  zap trash: [
    "~/Library/Application Support/Uttrflow",
    "~/Library/Caches/com.uttrflow.Uttrflow",
    "~/Library/Preferences/com.uttrflow.Uttrflow.plist",
  ]
end
