class Redstart < Formula
  desc "Tailscale-native ACP coding agent host bridge and Web UI"
  homepage "https://redstart.westness.cc/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bradwestness/redstart/releases/download/v0.11.1/redstart-server-v0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "ab6f683a6daaf3e606808cd808e3051301dc47c190f0ed6cde7c07abd5626bfb"
    end
    on_intel do
      url "https://github.com/bradwestness/redstart/releases/download/v0.11.1/redstart-server-v0.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "89cce8fc8d3c141c7d8ff12802f0245bf0f0bfb05cb4fb4aedf2cb9b58cbb309"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bradwestness/redstart/releases/download/v0.11.1/redstart-server-v0.11.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "16b803a2f094859dc7b2b5cc79cd2e3c58243fda644c7bea890330409778589a"
    end
    on_intel do
      url "https://github.com/bradwestness/redstart/releases/download/v0.11.1/redstart-server-v0.11.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "80a58e130b5f84b9f35a5fc9c4e7689047299f5c4bc2927a10833fc73ff5d897"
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
