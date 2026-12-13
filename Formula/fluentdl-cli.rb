class FluentdlCli < Formula
  desc "Music service and audio tools CLI for search, track matching, and playlists"
  homepage "https://github.com/DerekYang2/FluentDL"
  version "0.1.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.1.1/fluentdl-cli-0.1.1-osx-arm64.tar.gz"
      sha256 "5303844836322297e3abf77039c5e941ceace66d043520bb73149925bf96740f"
    end
    on_intel do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.1.1/fluentdl-cli-0.1.1-osx-x64.tar.gz"
      sha256 "8aec3f1262921e10f892e79a6958cf04e4df5a2673efd0996cfc8b6ecc69e1b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.1.1/fluentdl-cli-0.1.1-linux-arm64.tar.gz"
      sha256 "9c47913997c036a55c0bf6fee9f4b9a68cef442eb567a92a9092965a642764a4"
    end
    on_intel do
      url "https://github.com/DerekYang2/FluentDL/releases/download/cli-v0.1.1/fluentdl-cli-0.1.1-linux-x64.tar.gz"
      sha256 "7575071114117d9e9114e891889a9eb677314d61800955a42b8730ac0b9901d7"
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
