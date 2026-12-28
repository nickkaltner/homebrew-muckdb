class Muckdb < Formula
  desc "Live web view and history for your duckdb databases"
  homepage "https://github.com/nickkaltner/muckdb"
  version "0.8.2"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/nickkaltner/muckdb/releases/download/v0.8.2/muckdb-0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "70c8a26c9b6fd5f9fdc1b79ce05a71b8a5f81a64530f7d2376b62a1d7cd092d3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nickkaltner/muckdb/releases/download/v0.8.2/muckdb-0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dcf61a297a7a1dd97d4eb9fbd19f6a4652caefc1fa68880c09bdd142d5d2bf70"
    end
  end

  def install
    bin.install "muckdb"
  end

  def caveats
    <<~EOS
      muckdb ships an agent skill that teaches coding agents how to drive it.

      First time? Install it into your skills directory:
        muckdb skill install

      Upgrading muckdb? The bundled skill is updated too — refresh your copy so
      agents get the latest guidance (this refreshes ~/.agents/skills/muckdb/SKILL.md):
        muckdb skill install --force

      Remove it again with:
        muckdb skill uninstall
    EOS
  end

  test do
    assert_match "v", shell_output("#{bin}/muckdb --version")
  end
end
