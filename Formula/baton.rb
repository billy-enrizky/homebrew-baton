class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.34/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b169f847aae1e797a3e18d13e95d261ccdf9e7cc91b4dbc5038b62e063be0f75"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.34/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b7edcaffc3f484c1699b0d40855ba663d9eb9334cad5907da16cb329122f77a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.34/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d63dd39d247978b8566f59395e1399a34e0cfc47e6a121d3533da9adb4e37903"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.34/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "42f08b15b3cb5504a4e2396c1f18ce4c3b2263e65f80c206bc296e68592b6d6f"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
