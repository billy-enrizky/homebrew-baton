class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.156/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0755230a7d063c9c28ef0d3bfffc7b558558982dd28d63e3994feffcc202b48b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.156/baton-x86_64-apple-darwin.tar.gz"
      sha256 "98bba366979d7f4c19086c5fbcdb419c76ee65b141c797bd9ae47e49c763db60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.156/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8c9a2e6bfb4c4b03ab7995b165a6ca13ad692c9cda16cb78410d8ddf3493503"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.156/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "880af834f12ecad63aa090932b46182b2a8f94a42cf7578aa03a2df651a7ca07"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
