class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.12.0/ovh-darwin-arm64.tar.gz"
      sha256 "04ea37c08edd9ccd006e0ede43c5d6ebd26d8b06f7321e4fbb72a0f7b9c80ec8"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.12.0/ovh-darwin-x64.tar.gz"
      sha256 "4ff7922ad7edcc030f9d21b6fb8847c7de0ed7ba7b0b0a6a156282669a30e5a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.12.0/ovh-linux-arm64.tar.gz"
      sha256 "815d50f50e7cfd09622c0c86a00cb4ddb5011e2ef643a59db133deba6081f564"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.12.0/ovh-linux-x64.tar.gz"
      sha256 "b9e50421efe936772a0ca539e68df51c38ccd4c623ef519075dc0eb4c6e805d8"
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
