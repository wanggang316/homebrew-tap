# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.5"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.5/cotask_0.1.5_darwin_arm64.tar.gz"
      sha256 "03e914e7c0e085461b1322f6360dab829eafb3f5ebde32e1e871b518d6ca7264"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.5/cotask_0.1.5_darwin_amd64.tar.gz"
      sha256 "deefd2b77593b68352c3885b8b66c4259b85dab8b85a43aa1e4c615d952a88ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.5/cotask_0.1.5_linux_arm64.tar.gz"
      sha256 "333178cd49f0d3d9bcb893690b5b08e244bd2c7e5d8874259c7aa108060a1ab6"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.5/cotask_0.1.5_linux_amd64.tar.gz"
      sha256 "99cc4510bbdcd4a0cb36a14861379dd49385bf18c80300d5988a1e107d1b9ec9"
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
