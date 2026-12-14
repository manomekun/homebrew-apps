cask "imechen" do
  version "1.0.4"

  on_arm do
    sha256 "a50921d0d6d5fca7841d209b4b6c7739d10f79f5b269a7ab3ba109f3ee92896d"
    url "https://github.com/manomekun/imechen/releases/download/#{version}/imechen_#{version}_aarch64.dmg"
  end

  on_intel do
    sha256 "ef7c7ae4d533393ac5480ddf95fe5cd2f05192de18e38999b84124fb4f7c5050"
    url "https://github.com/manomekun/imechen/releases/download/#{version}/imechen_#{version}_x64.dmg"
  end

  name "imechen"
  desc "Offline image/video converter and compressor"
  homepage "https://github.com/manomekun/imechen"

  depends_on macos: :monterey

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-r", "-d", "com.apple.quarantine", "#{appdir}/imechen.app"],
                   sudo: false
  end

  app "imechen.app"
end
