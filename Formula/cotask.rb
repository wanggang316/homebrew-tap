# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.3"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.3/cotask_0.1.3_darwin_arm64.tar.gz"
      sha256 "a66625e161f9be5a3627b8283770f88dca5eb0dafd79e356561061ea685c827d"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.3/cotask_0.1.3_darwin_amd64.tar.gz"
      sha256 "da9e69b08603a58172e1f4d9f7661559786eea6829dc48cb19791055f1a66e30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.3/cotask_0.1.3_linux_arm64.tar.gz"
      sha256 "0a01a3a384ef1ecaaea699d6dab4507985a522f06120bb5fbbb4d72ced972822"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.3/cotask_0.1.3_linux_amd64.tar.gz"
      sha256 "efc1e104d0cfecd7aea74be9d7ba81743fcf9a5e49de5a338117766f2d6fc8b5"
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
