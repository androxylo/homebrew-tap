class MqaDetector < Formula
  desc "Read-only FLAC library auditor with a read-only MCP stdio server"
  homepage "https://github.com/androxylo/mqa_detector"
  version "0.1.5"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/androxylo/mqa_detector/releases/download/v0.1.5/mqa-detector-v0.1.5-macos-universal.tar.gz"
    sha256 "51a7bf028589283515dd9dbedf46b098f411033cc485638d15d0c4fb0b578ea2"
  end

  on_linux do
    on_intel do
      url "https://github.com/androxylo/mqa_detector/releases/download/v0.1.5/mqa-detector-v0.1.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "995df9d8a482b1d3028194af455b4c67178f224859fad30da3397258bc895ec2"
    end
    on_arm do
      url "https://github.com/androxylo/mqa_detector/releases/download/v0.1.5/mqa-detector-v0.1.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "927b74e8d8f2d15c3eea389c488f2ea7d60f4c9f430ba7174b2f32902757a8c6"
    end
  end

  def install
    bin.install "mqa-detector"
    doc.install "README.md", "THIRD-PARTY-LICENSES.txt"
    doc.install "docs/GLOSSARY.md" if File.exist?("docs/GLOSSARY.md")
  end

  def caveats
    <<~EOS
      Run `mqa-detector scan /path/to/music` first; every other command reads the
      database it creates. Register the MCP server with an absolute path, e.g.:
        claude mcp add mqa-detector -- #{opt_bin}/mqa-detector mcp
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mqa-detector --version")
    system bin/"mqa-detector", "mcp", "--help"
  end
end
