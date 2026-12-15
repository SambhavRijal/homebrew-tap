cask "pocketknife" do
  version "0.3.1"
  sha256 "3335bfdf0503c0323668e1248cf4e64a6d00d4637732bcd2598ceb0c13c0f679"

  url "https://github.com/SambhavRijal/pocketknife/releases/download/v#{version}/Pocketknife-#{version}.zip"
  name "Pocketknife"
  desc "macOS menu bar utility with capture, Wi-Fi, cleaning, power, and system tools"
  homepage "https://github.com/SambhavRijal/pocketknife"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Pocketknife.app"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/Pocketknife.app"],
          must_succeed: false
    end
  end

  zap trash: [
    "~/Library/Preferences/com.sambhavrijal.Pocketknife.plist",
    "~/Library/Application Support/Pocketknife",
    "~/Library/Caches/com.sambhavrijal.Pocketknife",
  ]
end
