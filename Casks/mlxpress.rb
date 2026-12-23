cask "mlxpress" do
  version "0.3.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/vahe-evoyan/mlxpress/releases/download/v#{version}/MLXpress-#{version}.zip"
  name "MLXpress"
  desc "Menu bar app to download, serve and use local MLX models"
  homepage "https://github.com/vahe-evoyan/mlxpress"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "uv"
  depends_on macos: :tahoe

  app "MLXpress.app"
  binary "#{appdir}/MLXpress.app/Contents/MacOS/mlxpress-cli", target: "mlxpress"

  zap launchctl: "com.local.mlx-lm-server",
      trash:     [
        "~/Library/LaunchAgents/com.local.mlx-lm-server.plist",
        "~/Library/Logs/mlx-lm-server.log",
        "~/Library/Preferences/org.evoyan.mlxpress.plist",
      ]

  caveats <<~EOS
    Open MLXpress once to install MLX-LM (it uses uv; no administrator password).

    Uninstalling keeps your downloaded models and MLX-LM:
      models:  ~/.cache/huggingface/hub   (manage them in MLXpress before uninstalling)
      MLX-LM:  uv tool uninstall mlx-lm
  EOS
end
