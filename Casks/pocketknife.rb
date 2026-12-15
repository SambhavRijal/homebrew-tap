cask "pocketknife" do
  version "0.3.0"
  sha256 "4a78f98c32bbe42fcbff5de99ca11f7d07e8406bd8f5c53bde55fc9f5e192049"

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
