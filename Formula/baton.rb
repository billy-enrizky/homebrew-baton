class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.417/baton-aarch64-apple-darwin.tar.gz"
      sha256 "5362735211d6af60e421b84db2cdf487fa530256f2da9f6566f0cdd46b40d174"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.417/baton-x86_64-apple-darwin.tar.gz"
      sha256 "f7fc1ff87055dc14d4594d4d142d38bcef85be9f07ad69097f7b424bc0f9d795"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.417/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba265ca17eba03607e1a20c2d3c0465b0535f407624fae474ace9916ddfdedf5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.417/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bed567bbda535f001bb81e06bbe0ad84e20c6351b13a64fe4e50aaca5188aaa8"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
