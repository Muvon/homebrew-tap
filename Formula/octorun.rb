# Written by .github/workflows/update-octorun.yml at each Octorun release.
# Change the template in that workflow, not this file.
class Octorun < Formula
  desc "Connects a Docker host to a control plane and hosts Octomind machines on it"
  homepage "https://github.com/muvon/octorun"
  version "0.2.1"
  license "Apache-2.0"

  # Only ARM macOS builds are published — no x86_64 macOS asset exists
  on_macos do
    on_arm do
      url "https://github.com/Muvon/octorun/releases/download/#{version}/octorun-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "444c8fd4d1affe3a08a5b3520a83f654acdc83a6eed6e7973043634d2cba7468"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/octorun --version")
  end
end
