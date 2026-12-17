class Authswap < Formula
  desc "Switch between multiple logged-in accounts for Railway, Vercel, gh and other CLIs"
  homepage "https://github.com/Manavarya09/authswap"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Manavarya09/authswap/releases/download/v0.1.0/authswap-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "1ce9b3dd170f88898b7f3a2eeadfc121118e3737c540a7d4f7507c27f89fedea"
    end
    on_intel do
      url "https://github.com/Manavarya09/authswap/releases/download/v0.1.0/authswap-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "701c4f98c3e845b96d5bb700604274a248d932d4f1168bbf81af5d3fa8590fc1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Manavarya09/authswap/releases/download/v0.1.0/authswap-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17991accf813aae78109b827848ec07a035bc20ed8652d560acb748ef21cb633"
    end
    on_intel do
      url "https://github.com/Manavarya09/authswap/releases/download/v0.1.0/authswap-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec2b208b5ac2e38fc5e57f3957930be862523a581f20b69e009e1f9725f93b29"
    end
  end

  def install
    bin.install "authswap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/authswap --version")
  end
end
