# Gerado por scripts/public-repo.mjs (repositório privado) a cada versão.
cask "forpm" do
  version "1.0.0"
  sha256 "ef7f9200409231b034455227f240d099924a1d610a6a5096ecd34f3dbf3ec34f"

  url "https://github.com/ronaldcampanari/forpm/releases/download/v#{version}/ForPM_#{version}_universal.dmg"
  name "ForPM"
  desc "Turn .docx and .pptx files into reusable templates, offline"
  homepage "https://github.com/ronaldcampanari/forpm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "ForPM.app"
end
