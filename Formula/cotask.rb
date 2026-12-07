# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.4"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.4/cotask_0.1.4_darwin_arm64.tar.gz"
      sha256 "c27eafeef2f88efffa05b5d2375ad38521fb65fb8a1fa2c8e7ba303be21fafd9"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.4/cotask_0.1.4_darwin_amd64.tar.gz"
      sha256 "ca960cf1d05eafa3ec7ca55db7877dd87962b716c4105ef0ce96b20fea18fd99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.4/cotask_0.1.4_linux_arm64.tar.gz"
      sha256 "7cb28e11783a30dd621ebacd28efbc902a1f6180e761fc2fc969fab0764d20d9"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.4/cotask_0.1.4_linux_amd64.tar.gz"
      sha256 "5073ee5c515ec2de5512ff793419c4ff99dc4ba71bc54a0c71e05a1b3eb23aac"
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
