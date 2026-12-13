class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.283/baton-aarch64-apple-darwin.tar.gz"
      sha256 "fc952c2b8b7e3dd4d795ae0d090c387c9b162d1f2af08f298dde88eb119bf6a4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.283/baton-x86_64-apple-darwin.tar.gz"
      sha256 "cd7dacfddc170d4f1b085d3306811312590884350f3dfb8dafb4da2614c07886"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.283/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ffb328140ad4b3ee982d1f800818f32ade1753123563165fd87b4e77219b909"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.283/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1e33ecac8379b41882c8082dda108b4f3018105e2f62438810dd18349cb964f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
