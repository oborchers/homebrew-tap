class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.1.0/ovh-darwin-arm64.tar.gz"
      sha256 "12398858e2a568942b05ae8a032bf7a40fdc930c8974acf718d0842b02b957c4"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.1.0/ovh-darwin-x64.tar.gz"
      sha256 "021b8822e06c3e345e5f1905c3d1ee6dedf8376e872acf009ae0971c0f4c5119"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.1.0/ovh-linux-arm64.tar.gz"
      sha256 "f8ceab3ba38c99d8a681c81e0bc9d42fb13b8c7609c78f27070ed6c628e3b4d3"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.1.0/ovh-linux-x64.tar.gz"
      sha256 "649f8699283e39b37755980f0ee6f7d13e1e3d2538a8709d85720b6de491b7bd"
    end
  end

  def install
    libexec.install "ovh", "web"
    bin.install_symlink libexec/"ovh"
  end

  test do
    pid = fork do
      exec bin/"ovh", "--home", testpath/"config", "--port", "17878"
    end
    begin
      sleep 2
      assert_equal "ok #{version}", shell_output("curl --fail --silent http://127.0.0.1:17878/healthz").strip
      assert_match "<!doctype html>", shell_output("curl --fail --silent http://127.0.0.1:17878/")
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
