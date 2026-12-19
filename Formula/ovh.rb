class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.10.0/ovh-darwin-arm64.tar.gz"
      sha256 "1848bd9cc5f7b6b8c178373137b8603df6de2f8794de360f701a3a29a34d526e"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.10.0/ovh-darwin-x64.tar.gz"
      sha256 "9bf6ee0bbb4489438522e58de9f07bca39e9d334196792db8a145656cd36c492"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.10.0/ovh-linux-arm64.tar.gz"
      sha256 "f36cf90861eba4757ad07d8b43a48c9a41a38c178a4bc124547a51750384b7b7"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.10.0/ovh-linux-x64.tar.gz"
      sha256 "da37b29e4a3e7162b4a6f449b49a58ed971414a6414acaa78d573cf0d43297bc"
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
