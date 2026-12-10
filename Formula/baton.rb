class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.181/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7825956e298404315c290acc507c911c23200b1efe43f6d0429b49a486ce8aff"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.181/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ceb101252e679c05be12fdb6751e09f62ab77d15b0a683e17e4f5e009d7e604c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.181/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81a3babf6c1b80c9db5f3ee47d43632fff3934379fa654a14720220ba1887f73"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.181/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1bf3a59981161b85d7fd737844efcfc141095cb9e77eb485a532890ae767862d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
