class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.5/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1e75225914f1d0e0a6d471b5ff0e33a2dd34319223d36d55672d60c2b356d280"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.5/baton-x86_64-apple-darwin.tar.gz"
      sha256 "43f57e9fb4eb1df50cb92044e8080221a38a3758f95af45e0c7c20876cd3cd72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.5/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e51b60a821c5a145ee8b75f6af4c47dcb9f249bc7d77fa000901e5fd0edd468"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.5/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "942cf74c690ec60c1399d39648b0829d3d0eaf92a291187bab662fc40fa1e1bd"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
