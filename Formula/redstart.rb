class Redstart < Formula
  desc "Tailscale-native ACP coding agent host bridge and Web UI"
  homepage "https://redstart.westness.cc/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/redstart/releases/download/v0.13.0/redstart-server-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "fc231966f1582c1ad51eeb18245fdb1de6f19e8995ee7341d4a6edb06f1fe023"
    end
    on_intel do
      url "https://github.com/bradwestness/redstart/releases/download/v0.13.0/redstart-server-v0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "dac7191959620d2c96ca13b98ceabe0a415c6e5b4d198e408032f433f434afdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/redstart/releases/download/v0.13.0/redstart-server-v0.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b16a3a4905ea2f63057c4dfb7a0c4dd010b0b8c0bcb404d776b2cd977c01a44c"
    end
    on_intel do
      url "https://github.com/bradwestness/redstart/releases/download/v0.13.0/redstart-server-v0.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e3c62bfd0644eaab1e416aa3401fb8d26e183ef70117712b7f4b4f6ff51f9aad"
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
