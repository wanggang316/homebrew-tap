# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.10"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.10/cotask_0.1.10_darwin_arm64.tar.gz"
      sha256 "30ff970abd91a5c135b1d64c56dbf5dab2bf421e7ce2c6b95b82bc0c5d211ebf"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.10/cotask_0.1.10_darwin_amd64.tar.gz"
      sha256 "d7835bce43d215121f7b9c84b16466386c92852b33b61a6cfea253d6c9f866a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.10/cotask_0.1.10_linux_arm64.tar.gz"
      sha256 "7a8693dfde2893e7f0c9ced9a806a78cf245de5df926c909752b8882230b1a92"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.10/cotask_0.1.10_linux_amd64.tar.gz"
      sha256 "aa4b56ed2c634b99ad84a5a4061a8a5c1dececa56a9cc7c85335ba7b4ec70912"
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
