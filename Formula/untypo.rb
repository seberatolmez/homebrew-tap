class Untypo < Formula
  desc "See the typo fix before you press Enter, in your normal Bash"
  homepage "https://github.com/seberatolmez/untypo"
  license "MIT"

  on_macos do
    # macOS ships Bash 3.2; untypo needs 4.4 or newer.
    depends_on "bash"

    on_arm do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.0/untypo-darwin-arm64"
      sha256 "305af9cd9912dd9d39a72f62b1bc806a8931d30fbf8d5c373a8a5b0b29622220"
    end
    on_intel do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.0/untypo-darwin-x86_64"
      sha256 "e4a4fef28327f59271425536e3809c9408649f0b62ca5ad9b3a5a4e92cfbd36f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.0/untypo-linux-aarch64"
      sha256 "7473ea4a3636b4dd0058d5511f781a9301dfe4535b27afa9fdf9cb80d6011ac5"
    end
    on_intel do
      url "https://github.com/seberatolmez/untypo/releases/download/v0.3.0/untypo-linux-x86_64"
      sha256 "c29e8ca2297232ab462fd9501f3be2410661c895e069572a5b12429c8e78db7c"
    end
  end

  def install
    bin.install Dir["untypo-*"].first => "untypo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/untypo --version")
  end
end
