class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.4.0/ovh-darwin-arm64.tar.gz"
      sha256 "3c77aa94351a973c2b415ffeafd63ea9073e0fcaf0a06273ba5050f60b3cc6d8"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.4.0/ovh-darwin-x64.tar.gz"
      sha256 "afec2d7b8bcce4f4b7f4e76bd7d64e3c4d12a6ccebe4abe95bb40713bc349e62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.4.0/ovh-linux-arm64.tar.gz"
      sha256 "5f3fc4bb39a515cea179444c64c458e2075bb0d4e7e470f23c7a2ab584d1e72d"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.4.0/ovh-linux-x64.tar.gz"
      sha256 "9866c740ae36e7bb8cd508b86196fb5d440cb054d40efd2dddab5e1da1223a26"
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
