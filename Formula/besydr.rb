# Written by .github/workflows/update-besydr.yml at each Besydr release.
# Change the template in that workflow, not this file.
class Besydr < Formula
  desc "Supervisor and memory that runs beside a coding agent"
  homepage "https://besydr.com"
  version "0.11.0"
  license :cannot_represent

  # Only ARM macOS builds are published — no x86_64 macOS asset exists
  on_macos do
    on_arm do
      url "https://cdn.besydr.com/#{version}/besydr-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "4089c430e4b6d76c606e116a64b7cb07b40958825d6004f492e6774fa98fdb39"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.besydr.com/#{version}/besydr-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8ae59dd7ba7b2d2f5979c3522eb46cab0a4e822554bcdb7caf44c7a902309204"
    end

    on_intel do
      url "https://cdn.besydr.com/#{version}/besydr-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "390c5cdc3600d6e2e04b8e2203418d8df23307936ae5b91239194f452e407673"
    end
  end

  def install
    bin.install "besydr"
  end

  def caveats
    <<~EOS
      Connect a coding agent with one of:
        besydr install claude
        besydr install codex
        besydr install opencode
        besydr install pi

      Homebrew updates this copy: brew upgrade besydr
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/besydr --version")
  end
end
