class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.5.0/ovh-darwin-arm64.tar.gz"
      sha256 "846d077ec3f0f70a476c5c0f3dec4362a746243165383b4ed5ae088532484e01"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.5.0/ovh-darwin-x64.tar.gz"
      sha256 "b4dc3a9418f6eb83079ae307f0c9ffefc97bbe1379a09607fe9cbdf48fab3ced"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.5.0/ovh-linux-arm64.tar.gz"
      sha256 "dce493056a1ddbead6be629c0cff98914691fc8b60dcf202f11244f5311d8cd1"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.5.0/ovh-linux-x64.tar.gz"
      sha256 "5f8430ba65a4197e1276b81d1c34a2040f91c5cea3dd5a2eeb1efb1a0332133d"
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
