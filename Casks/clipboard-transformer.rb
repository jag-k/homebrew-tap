# typed: strict
# frozen_string_literal: true

cask "clipboard-transformer" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:          "17f60338d34d94390e18fc3114485a9b5bbebfc1c99604ef91c09ef85991a4c1",
         intel:        "d20e106c35f686fdadf1720f83447f86f0d25b0ae14ce9a74b1a5f2ad7c87e2e",
         x86_64_linux: "219a4bb69b1fe7c8bb184e5f6628e055482a6e4516afbd29816a108cefec6090"

  on_macos do
    url "https://github.com/jag-k/clipboard-transformer/releases/download/v#{version}/clipboard-transformer-#{version}-#{arch}-apple-darwin-homebrew.zip"

    depends_on macos: :ventura

    app "Clipboard Transformer.app"
    binary "clipboard-transformer"

    caveats <<~EOS
      Run on Startup is controlled from the app's tray menu.
    EOS
  end
  on_linux do
    url "https://github.com/jag-k/clipboard-transformer/releases/download/v#{version}/clipboard-transformer-#{version}-x86_64-linux-homebrew.tar.xz"

    depends_on arch: :x86_64

    app_image "Clipboard Transformer.AppImage"
    binary "clipboard-transformer"
  end

  name "Clipboard Transformer"
  desc "Rule-based clipboard transformer"
  homepage "https://github.com/jag-k/clipboard-transformer"
end
