class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.235/baton-aarch64-apple-darwin.tar.gz"
      sha256 "6e5412acabe5141247fc2dd117f82e00bb99bd43a12f0d56e8b4b3ff19b33e8f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.235/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c1e2529f277aa15f3bed3515c0d251dddafd6271e5e8322809fcdcc359f6df8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.235/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f316f366a6937205b7a8dc5eeba3b0c72c587594aaca5f8323ece02bc74cd82a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.235/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "61411b2450830ea2cde661932a846309f48cdffb775c9f794727028aa33dfc4d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
