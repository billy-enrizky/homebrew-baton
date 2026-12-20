class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.370/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3fc91a8aefa8abc4c6726cd65152ec4730762c7ffc0c3f3b91f4d5482ce336a6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.370/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f64a348f912474ddb4e341a1ae38094d87b60d0a3089cbd6119c76ee7eb9136a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.370/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4515e19b8fa692d49d090157aa8978311e8c7d37c9925c9f6de7996423768d4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.370/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e165a95400d6935d1ef2c2b1c5ff0bbc9c51822b1dff81cb9d3abb90e9bc7c3e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
