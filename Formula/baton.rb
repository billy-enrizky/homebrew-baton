class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.67/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b9ea4bf5ceceb811cbbcc5bf9c595c9763bd13ca303d515a049f6d5b161ee545"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.67/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3282a97d4eceb735dea7331537ac181a07e23ae41ae17a1c92f50267b155593a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.67/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17699998b1ebdd9b6a76d678acc92888744d7b03cd91a0f76ee0b62ed3598564"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.67/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "acadab515a12f3f50e178c27477b105e8d11d75a746b1052f7f4077cbbe84992"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
