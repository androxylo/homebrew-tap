class MqaDetector < Formula
  desc "Read-only FLAC library auditor with a read-only MCP stdio server"
  homepage "https://github.com/androxylo/mqa_detector"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/androxylo/mqa_detector/releases/download/v0.1.7/mqa-detector-v0.1.7-macos-universal.tar.gz"
    sha256 "45eda2b0babc607e81e5df1f944b4efccdadceed3d7fbb2b1597122549cf48ff"
  end

  on_linux do
    on_intel do
      url "https://github.com/androxylo/mqa_detector/releases/download/v0.1.7/mqa-detector-v0.1.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "29edb66a53d178208e8dc1e72ee0abc861f8f2891126b5fe51a75b590089a900"
    end
    on_arm do
      url "https://github.com/androxylo/mqa_detector/releases/download/v0.1.7/mqa-detector-v0.1.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f152364a14f5ecee5e80f48bf1b896850e408b953a9f76ab75abd31fbca0e11e"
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
