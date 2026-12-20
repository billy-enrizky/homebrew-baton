class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.371/baton-aarch64-apple-darwin.tar.gz"
      sha256 "146ade0e324f151c5860a52ef6ede344b5c46b19a8dac858210e8e3805276d15"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.371/baton-x86_64-apple-darwin.tar.gz"
      sha256 "e750cb490e76bdb4ad01afb4e2598ca227fd98d329aee8940f8f93823eca998b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.371/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e50ab1178099d9467f06897b3b848d387195047cb4e4e3972aace8f653a98e8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.371/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94d90acaa37658e20a29fbb8976ad92a69cfcdd8a9ca93b86f2389f78006244e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
