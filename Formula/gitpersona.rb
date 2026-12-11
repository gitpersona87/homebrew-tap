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
  version "1.1.0"

  on_macos do
    on_arm do
      url "https://github.com/gitpersona87/gitpersona-releases/releases/download/cli-v#{version}/gitpersona-aarch64-apple-darwin"
      sha256 "97f7bd1a5e80600f5061d5fc9867f74d665247d3a67bb40dabc0d9203f555af7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitpersona87/gitpersona-releases/releases/download/cli-v#{version}/gitpersona-aarch64-unknown-linux-gnu"
      sha256 "b802ad3fae79ff73596b69a60670c46f710ea4b06308ee75c8b83e3f780f8be0"
    end
    on_intel do
      url "https://github.com/gitpersona87/gitpersona-releases/releases/download/cli-v#{version}/gitpersona-x86_64-unknown-linux-gnu"
      sha256 "c23f6469e94c8f084de00a46edc9e1ae85bcf52d670342dbbd692167b65b8da3"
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
