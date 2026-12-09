class Byeoljari < Formula
  desc "Find the right agent skill for the task, and load only that one"
  homepage "https://github.com/choidaruhan/byeoljari"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/choidaruhan/byeoljari/releases/download/v0.6.1/byeoljari-aarch64-apple-darwin.tar.gz"
      sha256 "d778ee8d050eeb9af04d2557ff13292b7ee0f5b71695533cea3567cd2adb71e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/choidaruhan/byeoljari/releases/download/v0.6.1/byeoljari-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec72afeff14c73d44b4a56193d1b566b7726032dc225cd8f0834663229263292"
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
