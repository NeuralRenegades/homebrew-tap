cask "convoluted" do
  version "0.1.3"
  sha256 "0c5b55db2f5327c3fc0d102c8bd7d01ff15217f8767526ed7cf3cc4048e08db2"

  url "https://github.com/NeuralRenegades/homebrew-tap/releases/download/convoluted-#{version}/Convoluted_#{version}_universal.dmg"
  name "Convoluted"
  desc "Issue tracker for small teams"
  homepage "https://github.com/NeuralRenegades/homebrew-tap"

  app "Convoluted.app"

  zap trash: [
    "~/Library/Application Support/dev.convoluted.desktop",
    "~/Library/Caches/dev.convoluted.desktop",
    "~/Library/WebKit/dev.convoluted.desktop",
  ]

  caveats <<~EOS
    macOS blocks Convoluted the first time, since Apple hasn't notarized it.
    Open it once, then allow it in System Settings > Privacy & Security.
  EOS
end
