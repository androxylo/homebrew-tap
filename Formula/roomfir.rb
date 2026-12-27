class Roomfir < Formula
  desc "Room-correction FIR generator and passive crossover designer with MCP server"
  homepage "https://github.com/androxylo/roomfir"
  version "0.3.6"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/androxylo/roomfir/releases/download/v0.3.6/roomfir-v0.3.6-macos-universal.tar.gz"
    sha256 "afd318cb4910b1b1d36cf41f3fc6e3c5b3c5c0e12da5481567b5b6c20ebc7e5f"
  end

  on_linux do
    # Only x86_64 Linux is released today; add an on_arm block once
    # roomfir-vX.Y.Z-aarch64-unknown-linux-musl.tar.gz ships.
    depends_on arch: :x86_64
    url "https://github.com/androxylo/roomfir/releases/download/v0.3.6/roomfir-v0.3.6-x86_64-unknown-linux-musl.tar.gz"
    sha256 "9929305100b672b3200ddeb9a19e68931113b777f6d4aed258d2ab80bfce6cf9"
  end

  def install
    bin.install "roomfir"
    pkgshare.install "roomfir.example.toml", "samples"
    doc.install "README.md", "THIRD-PARTY-LICENSES.txt", "docs"
  end

  def caveats
    <<~EOS
      Live measurement (capture/playback) is Windows-only; offline analysis, filter
      design, crossover simulation and the MCP server work here. Example config:
        #{opt_pkgshare}/roomfir.example.toml
      Register the MCP server with an absolute path, e.g.:
        claude mcp add roomfir -- #{opt_bin}/roomfir mcp
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/roomfir --version")
  end
end
