class FluentdlCli < Formula
  desc "Music service and audio tools CLI for search, track matching, and playlists"
  homepage "https://github.com/DerekYang2/FluentDL"
  version "0.3.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.3.0/fluentdl-cli-0.3.0-osx-arm64.tar.gz"
      sha256 "8adbf5affe52f249d55359bbe385fd6a8d8823133e132ea962ffbfaa6813e89f"
    end
    on_intel do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.3.0/fluentdl-cli-0.3.0-osx-x64.tar.gz"
      sha256 "d51c109d85447dc4a898c7ee4996a6c39681cbc56abd7a2eae64fbf6191946dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.3.0/fluentdl-cli-0.3.0-linux-arm64.tar.gz"
      sha256 "0a9b06871bd82cc3570e89470fa5019fb4175a76127c34575d39445189f5fff9"
    end
    on_intel do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.3.0/fluentdl-cli-0.3.0-linux-x64.tar.gz"
      sha256 "3c9d54e0c9a0a87c69dc961e33db2989f4ffd78af06459dee754df6a18d08bdd"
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
