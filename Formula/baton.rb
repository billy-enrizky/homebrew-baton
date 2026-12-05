class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.50/baton-aarch64-apple-darwin.tar.gz"
      sha256 "4d812c0e077ec9dd2a532f7c5d7d50185513af4d188d524509a9d5fc14d5f5b6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.50/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b97e99f812f99bbdfea20ed002ccb9d13efe859e5b09032405555b2ddc91ae4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.50/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a7d1c6d779dbc8ea88afb3948b68c24e98994f78a67aef5e7d47cc477c66b6b7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.50/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d9ca9fd4715f0638f6c577e60eed7361d93c0ddf25e85192aca2e240ce84032"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
