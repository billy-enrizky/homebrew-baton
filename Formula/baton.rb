class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.380/baton-aarch64-apple-darwin.tar.gz"
      sha256 "fd2625eb7712ab170f9f7cc59050990ad32f9907c2a168df8aff5cf85fde7055"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.380/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2b9b0128b73dba52511eebf6c151a004ea52c852c5c1ef8c8e2deb17187b94ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.380/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6efc80c2614f549faa4c622eb4ce76ffea2935cfd30f966a9dc9ecece78df690"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.380/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b6f91dae3ca6b4851f89f917e37093afb1391967c16b701a7eac6242d070d0c"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
