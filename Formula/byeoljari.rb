class Byeoljari < Formula
  desc "Find the right agent skill for the task, and load only that one"
  homepage "https://github.com/choidaruhan/byeoljari"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/choidaruhan/byeoljari/releases/download/v0.4.0/byeoljari-aarch64-apple-darwin.tar.gz"
      sha256 "70d967540276c98f3a5e8eb0ab85e9b7222db60a0c06ce9d74544be77f753797"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/choidaruhan/byeoljari/releases/download/v0.4.0/byeoljari-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f215d38f5261385c87d0276664e1d5e8b10854860d47af5db2b1a6aff720cd0"
    end
  end

  def install
    bin.install "byeol"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/byeol version")
    assert_match "English keywords only", shell_output("#{bin}/byeol find \uD55C\uAE00 2>&1", 2)
  end
end
