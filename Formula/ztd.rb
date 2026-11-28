class Ztd < Formula
  desc "Local task system for humans and agents"
  homepage "https://github.com/vmvarela/ztd"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vmvarela/ztd/releases/download/v0.4.2/ztd-aarch64-macos"
      sha256 "ef420de5c8627edba4f525b5ed11fb82578092dc1438a7f0565b2f7b136dc6d1"
    end
    on_intel do
      url "https://github.com/vmvarela/ztd/releases/download/v0.4.2/ztd-x86_64-macos"
      sha256 "92470b90e15e7e4841015ead06b5c238865aa46a246d31b779d371132ff62db7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vmvarela/ztd/releases/download/v0.4.2/ztd-aarch64-linux"
      sha256 "4d3783500090a5dba5f5626f2f29d47d41bba4b00f0fca44ad97ec871e99e283"
    end
    on_intel do
      url "https://github.com/vmvarela/ztd/releases/download/v0.4.2/ztd-x86_64-linux"
      sha256 "7eeddc8a5383ebfecc5ff7cada198d5248833ac23330789ee0bd29da6f9c17df"
    end
  end

  resource "man" do
    url "https://github.com/vmvarela/ztd/releases/download/v0.4.2/ztd.1.gz"
    sha256 "c1897533e73470bcd22d50140945bddbe2f6efba53500d950dea598a72ac8704"
  end

  def install
    bin.install Dir["ztd*"].first => "ztd"
    resource("man").stage do
      man1.install Dir["ztd.1*"].first
    end
  end

  test do
    assert_match "version", shell_output("#{bin}/ztd version 2>&1")
  end
end
