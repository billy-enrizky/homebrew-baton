class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.212/baton-aarch64-apple-darwin.tar.gz"
      sha256 "978e15c8dbe398907591d2950b238c196fd9f585029449460f47e5a5f62ae749"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.212/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b340aae1c034e47431960568be5c7ea79a25597dd6e7f2a7c98b0b9ef69f7b02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.212/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2123b2cf8c8eb0566ba824d40effcd37bd62c5a9c91700ca47bcee5d939d80fe"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.212/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00de3c2f35bdb9e3132b76b0d31781f4945ba5764f009852e718750f1c25d7c7"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
