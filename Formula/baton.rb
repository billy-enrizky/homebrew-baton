class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.292/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3da0b6ea6aec89f5ef347442ac308ab39367545fbb5470495d0a0011a5aa5fb5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.292/baton-x86_64-apple-darwin.tar.gz"
      sha256 "8dad45a3269c10e365cfb2fafddd79ae0e0b2d7cb045d3c359c9d58f7a465e54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.292/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c71ccdd11837c4f9af0bcdb3113c5391c1d8fe76cb08f45347a4b9faf51b14e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.292/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39e2626410f37e3ac9cb1c537e818972f3ea5a55d09dfb337416bc2f11bb8dee"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
