class SqlPipe < Formula
  desc "Read CSV from stdin, query with SQL, write CSV to stdout"
  homepage "https://github.com/vmvarela/sql-pipe"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.29.0/sql-pipe-aarch64-macos"
      sha256 "e670c6e9c6efe9c39da22a4f5b14984c1e277a39710a1a3a8fa7344a3aa0acdd"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.29.0/sql-pipe-x86_64-macos"
      sha256 "c8c3e571e15f5b5e55b9885d668c60f727d7f7061de05e91a095f3a6ac94fbab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.29.0/sql-pipe-aarch64-linux"
      sha256 "cc1f3fe3cd277a74bd5979ce264084ece9706298396309dc1516e1be49ab51b2"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.29.0/sql-pipe-x86_64-linux"
      sha256 "194f1e4181f840018cfd6279f387037f023f02acf5b997c0669cdf034a5c7573"
    end
  end

  resource "man" do
    url "https://github.com/vmvarela/sql-pipe/releases/download/v0.29.0/sql-pipe.1.gz"
    sha256 "c4cc54f134a7ee781fd6ce5035fc41d8a6892b1b9c5101db15ef719df4b25e90"
  end

  def install
    bin.install Dir["sql-pipe*"].first => "sql-pipe"
    resource("man").stage { man1.install Dir["*"].first => "sql-pipe.1.gz" }
  end

  test do
    assert_match "sql-pipe", shell_output("#{bin}/sql-pipe --version 2>&1")
  end
end
