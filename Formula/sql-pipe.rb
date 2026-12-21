class SqlPipe < Formula
  desc "Read CSV from stdin, query with SQL, write CSV to stdout"
  homepage "https://github.com/vmvarela/sql-pipe"
  version "0.28.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.2/sql-pipe-aarch64-macos"
      sha256 "b8d59f53dfb9d3e631536b7b1002bd4db2069ff1236c4587685cc4a48cd7528c"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.2/sql-pipe-x86_64-macos"
      sha256 "fbb85c9ca13a250b598049016a9d82f0f256ce4de55d68dbb7991ff6303e55ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.2/sql-pipe-aarch64-linux"
      sha256 "f7f53d35e45c4d8ca7578445d1e539722ba69d7f4d2a0c5c357735aad153f8b9"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.2/sql-pipe-x86_64-linux"
      sha256 "7c0d971257654df71ed7bc8f6959930677fd3f9c68f1a8cc0f166a5b42933c04"
    end
  end

  resource "man" do
    url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.2/sql-pipe.1.gz"
    sha256 "56664426f5d78b953d77ae8bc702cd5e028748f440109545acd1c4d560dae1f8"
  end

  def install
    bin.install Dir["sql-pipe*"].first => "sql-pipe"
    resource("man").stage { man1.install Dir["*"].first => "sql-pipe.1.gz" }
  end

  test do
    assert_match "sql-pipe", shell_output("#{bin}/sql-pipe --version 2>&1")
  end
end
