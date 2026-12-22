class Ovh < Formula
  desc "Headless voice harness for local tools and coding agents"
  homepage "https://github.com/oborchers/open-voice-harness"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.13.0/ovh-darwin-arm64.tar.gz"
      sha256 "c53d04aa74d01c230494b021806d8b319291bd192ae17a74db52c1dcac1cde20"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.13.0/ovh-darwin-x64.tar.gz"
      sha256 "ec55ab7ea3fa75d64389aa3ffcfc1e0defd5cbc0daabe95f655c2764ac1cca6f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.13.0/ovh-linux-arm64.tar.gz"
      sha256 "8655224ed4ac0abfcb8fdc3af0e286079428df82acbca60b47717add6f3e055a"
    else
      url "https://github.com/oborchers/open-voice-harness/releases/download/v0.13.0/ovh-linux-x64.tar.gz"
      sha256 "04cd25bf107cfb4c8b7637a4497ecbe9aaaf5899ae583f730b81c58322834b22"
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
