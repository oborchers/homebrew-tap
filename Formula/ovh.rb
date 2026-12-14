class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.7.1/ovh-darwin-arm64.tar.gz"
      sha256 "67775333321df63fb5a5db884184dfe2f241d7884d4277d4f5a757d5613cba7b"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.7.1/ovh-darwin-x64.tar.gz"
      sha256 "eae96ff4a272211eacf3571de81e09eb99d68db2dfcb44a67a1c29f6e18e8fcd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.7.1/ovh-linux-arm64.tar.gz"
      sha256 "536265829c6a6ffbed2922884a21591d6b2aa35487fa61b9367a97e8956e0d18"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.7.1/ovh-linux-x64.tar.gz"
      sha256 "92c613f9580bb110a7033a09eeac5aac77ff9f60c3f2385826b56f2008bf1b00"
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
