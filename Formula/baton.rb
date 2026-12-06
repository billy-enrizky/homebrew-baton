class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.58/baton-aarch64-apple-darwin.tar.gz"
      sha256 "83d2995b548cc953e567cc68bff8c83d048be1c3a6ba69fc55a8c01f49a77861"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.58/baton-x86_64-apple-darwin.tar.gz"
      sha256 "749419b67b9fb0a58bd4d51ff53e88b27923d5c938883f81c98733aa7a287780"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.58/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1bd1ba85b299534d4e15defe42906f3b2ea138a23619e2664086f32435c8f2c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.58/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "415dc851fb1806c8a5d504a46890747bdc1f1d7fe34e39c0f3f2d1eb4a880aee"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
