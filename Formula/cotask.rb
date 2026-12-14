# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.9"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.9/cotask_0.1.9_darwin_arm64.tar.gz"
      sha256 "243ad20c6690bdc649be1b21de034c059c1c657a4f64be10b1237e2d3156c8c7"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.9/cotask_0.1.9_darwin_amd64.tar.gz"
      sha256 "4739d7bd9413b7d0a30184e1a8e61886b765fcfc257e2d7f3f2a053fdb395005"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.9/cotask_0.1.9_linux_arm64.tar.gz"
      sha256 "c98657cf55289a4f6c48296ca07cf0a9a5b16d1a1cdb6622a782c2ebfac32517"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.9/cotask_0.1.9_linux_amd64.tar.gz"
      sha256 "4bccec1651feeeabaf0e68168c1dfe26d28722cbc3208d11db87beeed4e530bf"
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
