class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.195/baton-aarch64-apple-darwin.tar.gz"
      sha256 "cbd2083a41c690d8b0f9611fc439ac0ad1d8f98669bb7e5a4ed28540a444c035"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.195/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d693903596f3da30bda42a6a67e6de4d3394f5857a2a6f701cd4f9be6673da12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.195/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "210a8356ecb7b5272070bddcde90f1d0774b3621c104cdd9bf24fbe753b1a3c2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.195/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffac5d0673ab505caed6803052286fd2d7aaab5c1ae496611b53a12b53859aec"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
