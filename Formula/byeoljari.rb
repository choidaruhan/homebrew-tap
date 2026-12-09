class Byeoljari < Formula
  desc "Find the right agent skill for the task, and load only that one"
  homepage "https://github.com/choidaruhan/byeoljari"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/choidaruhan/byeoljari/releases/download/v0.5.0/byeoljari-aarch64-apple-darwin.tar.gz"
      sha256 "f6a56d35a3de954969fc6fb1b37d19ee5654851b4625ca751d34bbbc93fe3dc8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/choidaruhan/byeoljari/releases/download/v0.5.0/byeoljari-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bdc9900ff1664e03180c4e2eb3e9edd9f69166282081d64db7f9c8919bc9a4b5"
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
