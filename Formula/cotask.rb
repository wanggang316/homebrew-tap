# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.8"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.8/cotask_0.1.8_darwin_arm64.tar.gz"
      sha256 "c9ee237ef3baf9bf32e3b7ef4ba0cb13685fc0b21c96f6ab47e32da70d94cefd"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.8/cotask_0.1.8_darwin_amd64.tar.gz"
      sha256 "92a9ebaf079f9177b1e7b2ee600e41697299b8c0875817c1c621b11aad8a645e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.8/cotask_0.1.8_linux_arm64.tar.gz"
      sha256 "f01b8746c49474d822a8d4ea8dc7b4a5e2fc21dea1155ea2de840b0e4dea188e"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.8/cotask_0.1.8_linux_amd64.tar.gz"
      sha256 "34da1fb6126f93d88bc098f2d55cf9ae62d26296fdc285df50aa722fd29af90d"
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
