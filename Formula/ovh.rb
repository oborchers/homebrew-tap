class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.3.0/ovh-darwin-arm64.tar.gz"
      sha256 "5ddc037faa69cb4ca9d17eb10454811a5cff4371d110accfa517e9b7aa6408b4"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.3.0/ovh-darwin-x64.tar.gz"
      sha256 "b771955ef341889b27be6e2c08c8e6bb447674473ebba2094de0cc1fffce6f35"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.3.0/ovh-linux-arm64.tar.gz"
      sha256 "e8e2f6afab246571e94b4f9c81ba9c3a4f81224d8ae71d30c939b55efd86802e"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.3.0/ovh-linux-x64.tar.gz"
      sha256 "1f2c2d26d19eec008615150de091b78ed3dad536521f729297c8bc787e81548b"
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
