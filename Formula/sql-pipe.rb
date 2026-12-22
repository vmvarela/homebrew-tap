class SqlPipe < Formula
  desc "Read CSV from stdin, query with SQL, write CSV to stdout"
  homepage "https://github.com/vmvarela/sql-pipe"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.30.0/sql-pipe-aarch64-macos"
      sha256 "3e51e22ce922874726535a0842af4d3523e859228442cd75553926ce1d79ccfb"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.30.0/sql-pipe-x86_64-macos"
      sha256 "18f65ecbb7e3707439f04a0e2b9a8682061d1a7411849489d7bd070b4ddfad9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.30.0/sql-pipe-aarch64-linux"
      sha256 "e527c90d376455f5468555224d243d76ba25da00b1367105424bc27c96aa2bc3"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.30.0/sql-pipe-x86_64-linux"
      sha256 "322d4363e80089c8afdb7d0494ae40ef89ffca4541a2e37e6f0a1a86a7f53eef"
    end
  end

  resource "man" do
    url "https://github.com/vmvarela/sql-pipe/releases/download/v0.30.0/sql-pipe.1.gz"
    sha256 "d0bc04889dad6643b586ee064de76f887d15216c5e4d3de0547d9a3e942c9466"
  end

  def install
    bin.install Dir["sql-pipe*"].first => "sql-pipe"
    resource("man").stage { man1.install Dir["*"].first => "sql-pipe.1.gz" }
  end

  test do
    assert_match "sql-pipe", shell_output("#{bin}/sql-pipe --version 2>&1")
  end
end
