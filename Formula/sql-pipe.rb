class SqlPipe < Formula
  desc "Read CSV from stdin, query with SQL, write CSV to stdout"
  homepage "https://github.com/vmvarela/sql-pipe"
  version "0.31.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.31.0/sql-pipe-aarch64-macos"
      sha256 "1251b5fc22f512b1464d9c589f5ae7c28e3831c0e41fce2cf09602b52b479927"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.31.0/sql-pipe-x86_64-macos"
      sha256 "b4bce2c10fad9f927b9171cbfe60229aeecb2d9865431afb66a8a99f19ea13b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.31.0/sql-pipe-aarch64-linux"
      sha256 "a13575413227ba91e74f30d1387f313da6ec40d2a166973f89a976635983bdf5"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.31.0/sql-pipe-x86_64-linux"
      sha256 "7ba1eff8bd2fb3f023997c4195db70f8d0362b594ee5c23c4389ff91605f8f05"
    end
  end

  resource "man" do
    url "https://github.com/vmvarela/sql-pipe/releases/download/v0.31.0/sql-pipe.1.gz"
    sha256 "abe6deb2d3734ffc3212ed0f24a758895d27a4ac33adfcf072ea672bdc643122"
  end

  def install
    bin.install Dir["sql-pipe*"].first => "sql-pipe"
    resource("man").stage { man1.install Dir["*"].first => "sql-pipe.1.gz" }
  end

  test do
    assert_match "sql-pipe", shell_output("#{bin}/sql-pipe --version 2>&1")
  end
end
