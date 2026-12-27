class Redstart < Formula
  desc "Tailscale-native ACP coding agent host bridge and Web UI"
  homepage "https://redstart.westness.cc/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/redstart/releases/download/v0.11.0/redstart-server-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "55e8fd1b35c4f5e723436e8fba5b7bc997bcb43f74a681646c55e8a6a8e94f04"
    end
    on_intel do
      url "https://github.com/bradwestness/redstart/releases/download/v0.11.0/redstart-server-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "fd2711f475fa072f2b9479d458c2ed5172fc11bceb9d39366aabf6bee0f37f31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/redstart/releases/download/v0.11.0/redstart-server-v0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bf8653ff7a25fa58ebad96783b22a540f516b94eebf33d4321c164c085daf9d8"
    end
    on_intel do
      url "https://github.com/bradwestness/redstart/releases/download/v0.11.0/redstart-server-v0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "117542fd7bf9b7175925c0b9577e861c2ddb4fc2e721585787b2571bad736ade"
    end
  end

  def install
    bin.install "redstart-server"
  end

  service do
    run [opt_bin/"redstart-server"]
    keep_alive true
    log_path var/"log/redstart-server.log"
    error_log_path var/"log/redstart-server.log"
  end

  test do
    assert_match "redstart-server #{version}", shell_output("#{bin}/redstart-server --version")
  end
end
