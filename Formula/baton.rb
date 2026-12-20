class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.379/baton-aarch64-apple-darwin.tar.gz"
      sha256 "09135d87b7c3868a36f3a3b2201b992b489ed8435ff789c2be69f4243e838da1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.379/baton-x86_64-apple-darwin.tar.gz"
      sha256 "360ba5307c5047caaf5966be76bb4e15988fead1231931eeb49f35109dbe8ed0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.379/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4cefabd510357c98416bf1b96c2aafce2a51abbca6c3836938c20d4aa3155428"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.379/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "039d2db7179c20315019913b06ef1c734530bf45207ee622dd29486a8a071b0e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
