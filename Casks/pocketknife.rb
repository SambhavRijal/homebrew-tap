cask "pocketknife" do
  version "0.1.4"
  sha256 "cf02f7f995f7426d3799a9591a5bad7d5a7f7ac5fc266f1ab7f5a29ca555e11c"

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
