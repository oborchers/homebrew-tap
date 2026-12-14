class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.6.0/ovh-darwin-arm64.tar.gz"
      sha256 "adcf9301a0dd07b49311bbec3b6bd5e256730a3688df00db7e3390714c03a452"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.6.0/ovh-darwin-x64.tar.gz"
      sha256 "1110899e07128edf5e0d480a83ef3a439c45969916a8f70ddeb69a01175b132f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.6.0/ovh-linux-arm64.tar.gz"
      sha256 "9eaa25f4036ebb31dca465c3aa6e2f5e3a377e5afdc6b5ca832e7a1b430678c9"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.6.0/ovh-linux-x64.tar.gz"
      sha256 "41eb8e03f9a338d8519a48ab7d07dbc02ab4ae3174b8d6a8bfba7a8d2e2a2ff5"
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
