class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.403/baton-aarch64-apple-darwin.tar.gz"
      sha256 "dbd4e972f6b6c5eecb308a163315991e337e05e05a1c70d260999dab06195990"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.403/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b9d5866913b5e3784220097f69eabe26676fce647e6953f0e30f7000d1023cdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.403/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c02912f4c9a4b7a3f619bdacfdd307be6b95fcd582f182a394dd24f6dfe479c5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.403/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a899134f935569a950b0768075303440f020298beaa724fc528160293c266202"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
