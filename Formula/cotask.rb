# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.2"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.2/cotask_0.1.2_darwin_arm64.tar.gz"
      sha256 "49b043f382cab8e2ba899e7e4a8f96fa3835288b439c91cf6f24f5f49cf8ead8"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.2/cotask_0.1.2_darwin_amd64.tar.gz"
      sha256 "218e0a1a3afa900b869811567d96375a562a73f0924c3d4f476b75ba95793374"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.2/cotask_0.1.2_linux_arm64.tar.gz"
      sha256 "fb5027c5f319d44fabba734fc0d284bc0e647c9eb5127f9ab783447b379bee30"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.2/cotask_0.1.2_linux_amd64.tar.gz"
      sha256 "224384f89d95a2ea5104c7d74860db8e945be14fdfe2eefb7d9ef210cff8960b"
    end
  end

  def install
    bin.install "cotask"
    generate_completions_from_executable(bin/"cotask", "completion")
  end

  def caveats
    <<~EOS
      Connect this machine: copy the connect command from Settings → Agents
      in the Cotask web app and run it here.

      Update later with `cotask upgrade`: it runs brew upgrade and restarts
      the agent daemon. After a plain `brew upgrade cotask`, restart the
      daemon yourself: cotask daemon stop && cotask daemon start
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cotask --version")
  end
end
