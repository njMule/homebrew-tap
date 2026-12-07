cask "njmule" do
  version "0.5.2"
  sha256 "8e76b7f2d15c3a2fa0092bebc127679c2fb93a2ecab4727d71bd0e74fc3b13b8"

  url "https://github.com/njMule/njMule/releases/download/v#{version}/njmule-#{version}-macos-arm64.dmg",
      verified: "github.com/njMule/njMule/"
  name "njMule"
  desc "Modern eD2K and Kad file-sharing client, compatible with eMule"
  homepage "https://njmule.github.io/njMule/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "njMule.app"
  binary "#{appdir}/njMule.app/Contents/MacOS/njmule"

  uninstall quit: "org.njmule.njMule"

  zap trash: [
    "~/Library/Application Support/njMule",
    "~/Library/Caches/org.njmule.njMule",
    "~/Library/Logs/njMule",
  ]

  caveats <<~EOS
    njMule is signed ad hoc and not notarized by Apple, so macOS Gatekeeper may block its first launch.
    Open System Settings -> Privacy & Security and choose Open Anyway, or clear the quarantine flag:

      xattr -dr com.apple.quarantine /Applications/njMule.app
  EOS
end
