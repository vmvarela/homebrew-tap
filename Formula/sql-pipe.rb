class SqlPipe < Formula
  desc "Read CSV from stdin, query with SQL, write CSV to stdout"
  homepage "https://github.com/vmvarela/sql-pipe"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.0/sql-pipe-aarch64-macos"
      sha256 "6b5980be51baa3b3958b4dfdb592fb0be94aeedb60600f1c45b2c5297a761501"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.0/sql-pipe-x86_64-macos"
      sha256 "94322767a03827961f29a2494028e5635afadc8172bb08e2b5de894cbeb3d784"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.0/sql-pipe-aarch64-linux"
      sha256 "463bb5491441850051eaaad773c7d9368004aa86b6d77f7ad1095163a8c07fe5"
    end
    on_intel do
      url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.0/sql-pipe-x86_64-linux"
      sha256 "423d42698b1d1804800acbd146a58f709c0405d07ea4a8ee5a545239d24aae73"
    end
  end

  resource "man" do
    url "https://github.com/vmvarela/sql-pipe/releases/download/v0.28.0/sql-pipe.1.gz"
    sha256 "603fd503f7b0da9b0dc6593c2a439f35ad740875c37401c224086733ab2a8374"
  end

  def install
    bin.install Dir["sql-pipe*"].first => "sql-pipe"
    resource("man").stage { man1.install Dir["*"].first => "sql-pipe.1.gz" }
  end

  test do
    assert_match "sql-pipe", shell_output("#{bin}/sql-pipe --version 2>&1")
  end
end
