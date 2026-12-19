class FluentdlCli < Formula
  desc "Music service and audio tools CLI for search, track matching, and playlists"
  homepage "https://github.com/DerekYang2/FluentDL"
  version "0.2.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.2.0/fluentdl-cli-0.2.0-osx-arm64.tar.gz"
      sha256 "23eda04c1661c987a62b757383f182b3411b5cdc94b014f35c01a078e426b12f"
    end
    on_intel do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.2.0/fluentdl-cli-0.2.0-osx-x64.tar.gz"
      sha256 "8605b8dc2f3c258acd21107a7c5627da1acee67d611a343533af533154ca727b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.2.0/fluentdl-cli-0.2.0-linux-arm64.tar.gz"
      sha256 "6f823b4f4120909c05185060b5fd7428e8a554e8c74fde88b7b553262b3f7fcf"
    end
    on_intel do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.2.0/fluentdl-cli-0.2.0-linux-x64.tar.gz"
      sha256 "354f8aad002ef4491ad4900b3ab72ae86bdec548270f41a2e9179d5c079f7dc1"
    end
  end

  def install
    libexec.install Dir["*"]
    chmod 0755, libexec/"fluentdl-cli"
    ffmpeg = libexec/"Assets/ffmpeg/bin/ffmpeg"
    chmod 0755, ffmpeg if ffmpeg.exist?
    bin.write_exec_script libexec/"fluentdl-cli"
  end

  test do
    assert_match "fluentdl-cli config set", shell_output("#{bin}/fluentdl-cli --help")
    settings = testpath/"settings.json"
    settings.write("{}\n")
    ENV["FLUENTDL_SETTINGS_PATH"] = settings.to_s
    data = JSON.parse(shell_output("#{bin}/fluentdl-cli check-settings"))
    assert_equal true, data["loaded"]
    assert_equal true, data["ffmpegAvailable"]
  end
end
