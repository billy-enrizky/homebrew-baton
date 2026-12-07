class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.84/baton-aarch64-apple-darwin.tar.gz"
      sha256 "23ab5fb954c1497d9035abcd4227b7b7952d6247f749a0c24ed503f4a1cecafe"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.84/baton-x86_64-apple-darwin.tar.gz"
      sha256 "5f8123645bdbad832098741c09a93af30f37299c78222f3beeacf0eed8f891e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.84/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a945486abb42c077f3ac9602d048d21f25285c5949b7cbc6c58c1aacc440a0e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.84/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6bb0325576db36d95bb2cf7d8314ab02792e00084a0f09856e431bb0e3d53b6"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
