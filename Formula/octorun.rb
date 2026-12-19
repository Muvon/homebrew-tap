# Written by .github/workflows/update-octorun.yml at each Octorun release.
# Change the template in that workflow, not this file.
class Octorun < Formula
  desc "Connects a Docker host to a control plane and hosts Octomind machines on it"
  homepage "https://github.com/muvon/octorun"
  version "0.7.1"
  license "Apache-2.0"

  # Only ARM macOS builds are published — no x86_64 macOS asset exists
  on_macos do
    on_arm do
      url "https://cdn.octomind.run/download/octorun/#{version}/octorun-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "9e94aa6074108bf8f0a7fe38e2b00dfe6451a0e769d4cf2f12aad8563333bd2d"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/octorun --version")
  end
end
