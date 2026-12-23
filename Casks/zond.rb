cask "zond" do
  version "1.0.2"
  sha256 "71977d6a9d4049225abf528b7d8b9d033178b5d17e2a1663a0b8d965da09b035"

  url "https://github.com/pparshin/zond/releases/download/v#{version}/Zond-#{version}-darwin.dmg"
  name "Zond"
  desc "Local-first desktop client for REST and unary gRPC APIs"
  homepage "https://github.com/pparshin/zond"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Zond.app"

  caveats <<~EOS
    This release is ad-hoc signed without an Apple Developer ID certificate.
    If macOS Gatekeeper blocks the first launch, allow Zond in System Settings
    (Privacy & Security) or run:
      xattr -dr com.apple.quarantine /Applications/Zond.app
  EOS

  zap trash: [
    "~/Library/Application Support/zond",
    "~/Library/Caches/zond",
    "~/Library/Logs/Zond",
  ]
end
