class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.15.0/ovh-darwin-arm64.tar.gz"
      sha256 "ea9ccf794ec09feb2920766954fa1f6e2dbcc9b7653fa001f733fcfd3f740ec1"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.15.0/ovh-darwin-x64.tar.gz"
      sha256 "20cb6c847c54ddd184443bb520bd2edde90e3b7702d6ac8c49ea6aff9d3f2209"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.15.0/ovh-linux-arm64.tar.gz"
      sha256 "9956a93d7641818eaf94208b4e023fc475068199ce08693c07b07281fb44eeb5"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.15.0/ovh-linux-x64.tar.gz"
      sha256 "f4a0dfdcab3bba5808ee6619815a9959fe03f29ebb22ded206e05290ffc926e4"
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
