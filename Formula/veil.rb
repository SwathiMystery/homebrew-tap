class Veil < Formula
  desc "Self-hosted identity masking: a new email and password for every website you use"
  homepage "https://github.com/SwathiMystery/veil"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SwathiMystery/veil/releases/download/v0.1.5/veil_v0.1.5_darwin_arm64.tar.gz"
      sha256 "788903927fded2b9448b6fac5f6c41ba4444a722bd42b96da0661a9da475a17f"
    end
    on_intel do
      url "https://github.com/SwathiMystery/veil/releases/download/v0.1.5/veil_v0.1.5_darwin_amd64.tar.gz"
      sha256 "17415ad3909938e8d56d6dcc0a4dfa5aa40d6106465ff939a0d24d05d5bb2783"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SwathiMystery/veil/releases/download/v0.1.5/veil_v0.1.5_linux_arm64.tar.gz"
      sha256 "9e4077c83acd6617274237f3e280f210e97e13e76888b5d160abb8c595ae9d4d"
    end
    on_intel do
      url "https://github.com/SwathiMystery/veil/releases/download/v0.1.5/veil_v0.1.5_linux_amd64.tar.gz"
      sha256 "155397a368cb44fa6da70b5f396963d93a292e09e379f34f9b164f8a007b671f"
    end
  end

  def install
    bin.install "veil"
    pkgshare.install "extension"
    doc.install "README.md", "NOTICE"
  end

  def caveats
    <<~EOS
      First run:
        veil init --data ~/.veil
        veil serve --data ~/.veil
      then open http://127.0.0.1:8787
      The browser extension is in #{pkgshare}/extension (load it unpacked).
    EOS
  end

  test do
    assert_match "veil", shell_output("#{bin}/veil version")
  end
end
