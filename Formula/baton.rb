class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.312/baton-aarch64-apple-darwin.tar.gz"
      sha256 "cea1a4bf466c47e7b27bba01c91c31cd27fdce774021597279343b2df29484cf"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.312/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7c5c12728d7af82ef7ad8a5f2f65a3580227742240281724b137f141641f725c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.312/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc6fe00b60c5486ed647565df30d5b4a2c2fe5d825508360399cd0307ff2cdb6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.312/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc55ff4d3ab420cf742efd140456b83018ef65b3686801e91d35424a00ec9515"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
