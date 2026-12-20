class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.378/baton-aarch64-apple-darwin.tar.gz"
      sha256 "49000dcebaab0c3a6029a4106a16f379ee70a3a2074e374b63065559b462e04c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.378/baton-x86_64-apple-darwin.tar.gz"
      sha256 "75da0d8744f75d96a7924be46b41940e58320210022b08a9edce77056c04ccf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.378/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18c5135a0f2c596f41293d4835d35c21ff8b82d789145696df69a2511363a95e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.378/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89881e86c24c52de0863fdd0be8d977f40e620f4f5f8ff25bd15b5d0c7777794"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
