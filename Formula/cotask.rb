# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.7"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.7/cotask_0.1.7_darwin_arm64.tar.gz"
      sha256 "e74ab508393481ad4ac81152b55f90e4e6d5ccd461a53111d4faf514b3e9e8af"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.7/cotask_0.1.7_darwin_amd64.tar.gz"
      sha256 "6c5a394196ac00cea9a27d4a469f9d89c01927d7ff378d529ee04688ce8995bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.7/cotask_0.1.7_linux_arm64.tar.gz"
      sha256 "488af11b009b02698ee96967be5308c7cd6820c13c44fc1ad1acc0abd1e0e44d"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.7/cotask_0.1.7_linux_amd64.tar.gz"
      sha256 "9ed51d857a2f70edb6216486d36b50fa7f31850c34cb9f6411e1178f0baec427"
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
