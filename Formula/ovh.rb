class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.2.0/ovh-darwin-arm64.tar.gz"
      sha256 "397aebf8b3a1cbdac3684244a587da5a135bb7be4fc3d47208658a7000ab7328"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.2.0/ovh-darwin-x64.tar.gz"
      sha256 "4606383ca46c91053d2e2c8384d0ea9206594547e9a3314866bfadf11a210a6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.2.0/ovh-linux-arm64.tar.gz"
      sha256 "6c18741d928ed6b54728efab6a291b3d2f76288e337e4f6e4b607f1856f4d6cf"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.2.0/ovh-linux-x64.tar.gz"
      sha256 "7d2cc4ff9b4cc215f7a956a5b7053b638c20a5933df98d054bc840a0c4269f0e"
    end
  end

  def install
    libexec.install "ovh", "web"
    bin.install_symlink libexec/"ovh"
  end

  test do
    pid = fork do
      exec bin/"ovh", "--home", testpath/"config", "--port", "17878", "--no-open"
    end
    begin
      health = shell_output("curl --fail --silent --retry 5 --retry-connrefused http://127.0.0.1:17878/healthz")
      assert_equal "ok #{version}", health.strip
      assert_match "<!doctype html>", shell_output("curl --fail --silent http://127.0.0.1:17878/")
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
