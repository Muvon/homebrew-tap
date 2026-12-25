# Written by .github/workflows/update-octorun.yml at each Octorun release.
# Change the template in that workflow, not this file.
class Octorun < Formula
  desc "Connects a Docker host to a control plane and hosts Octomind machines on it"
  homepage "https://github.com/muvon/octorun"
  version "0.9.0"
  license "Apache-2.0"

  # Only ARM macOS builds are published — no x86_64 macOS asset exists
  on_macos do
    on_arm do
      url "https://cdn.octomind.run/download/octorun/#{version}/octorun-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "4e6ce5ea31f2249750cdd61ecd6c976d33ba2cbef24d5beb670e114a75278fa4"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/octorun --version")
  end
end
