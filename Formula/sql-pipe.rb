class SqlPipe < Formula
  desc "Read CSV from stdin, query with SQL, write CSV to stdout"
  homepage "https://github.com/vmvarela/sql-pipe"
  version "0.28.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.1/sql-pipe-aarch64-macos"
      sha256 "627068a8ebf72cc8091082844f1b2b975692e7a49bc3d6e9a415959fdd43fe35"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.1/sql-pipe-x86_64-macos"
      sha256 "a3b648f01585552ae56ddec8885edea279ec039dfa02fae3423d3dba3ff82b81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.1/sql-pipe-aarch64-linux"
      sha256 "51e0a6755ed3bb0bc132439bed75e026135d8e53f9b66a966356e37989854ef7"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.1/sql-pipe-x86_64-linux"
      sha256 "cdb8a9149facb5779cf4bd03f55df7ac55495cbe38ae7ea4d1c4ee1682ca6f54"
    end
  end

  resource "man" do
    url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.1/sql-pipe.1.gz"
    sha256 "1af24a6406a311f10221bb00c6c0538009807526314f1f354dd6a8d3e9cdf7e9"
  end

  def install
    bin.install Dir["sql-pipe*"].first => "sql-pipe"
    resource("man").stage { man1.install Dir["*"].first => "sql-pipe.1.gz" }
  end

  test do
    assert_match "sql-pipe", shell_output("#{bin}/sql-pipe --version 2>&1")
  end
end
