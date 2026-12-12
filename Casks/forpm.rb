# Gerado por scripts/public-repo.mjs (repositório privado) a cada versão.
cask "forpm" do
  version "1.1.0"
  sha256 "5ffef231f347bee5a19efa237a669e6ea5d80009b7d73d39d6af090d404e324b"

  url "https://github.com/ronaldcampanari/forpm/releases/download/v#{version}/ForPM_#{version}_universal.dmg"
  name "ForPM"
  desc "Turn .docx, .pptx and .xlsx files into reusable templates, offline"
  homepage "https://github.com/ronaldcampanari/forpm"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "ForPM.app"
end
