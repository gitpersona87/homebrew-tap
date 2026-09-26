# Homebrew formula for the GitPersona CLI. The `sha256` values are the contents
# of each `.sha256` sidecar published by the CLI Release workflow — refresh them
# per release.
#
# macOS Intel (x86_64-apple-darwin) is intentionally omitted: the CLI Release
# workflow does not build that target. Add an `on_intel` block under `on_macos`
# once the CI matrix produces `gitpersona-x86_64-apple-darwin`.

class Gitpersona < Formula
  desc "Manage and switch Git identities from the terminal"
  homepage "https://gitpersona.dev"
  version "1.0.3"

  on_macos do
    on_arm do
      url "https://github.com/Joshtri/gitpersona-releases/releases/download/cli-v#{version}/gitpersona-aarch64-apple-darwin"
      sha256 "5440aed0a9ac67c457085d9f5be1229a641f994c0ee0e7354a7501ded9f7d399"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Joshtri/gitpersona-releases/releases/download/cli-v#{version}/gitpersona-aarch64-unknown-linux-gnu"
      sha256 "b5994cd30369665f03d592917a4c0e08e28f7602d2e0268b5b12ee256df0a78a"
    end
    on_intel do
      url "https://github.com/Joshtri/gitpersona-releases/releases/download/cli-v#{version}/gitpersona-x86_64-unknown-linux-gnu"
      sha256 "572bd36c37970a483d0b2182622df11ef8198aeeb17ac798c619a48fbbda12be"
    end
  end

  def install
    # The downloaded asset keeps its platform-suffixed name; install it as `gitpersona`.
    bin.install Dir["gitpersona-*"].first => "gitpersona"
  end

  test do
    assert_match "gitpersona", shell_output("#{bin}/gitpersona --version")
  end
end
