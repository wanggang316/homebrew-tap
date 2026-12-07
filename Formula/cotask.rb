# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.0"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.0/cotask_0.1.0_darwin_arm64.tar.gz"
      sha256 "7011675a366b594a94e258fb74c2b743a7276d9f694293da7b70d17e9348236b"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.0/cotask_0.1.0_darwin_amd64.tar.gz"
      sha256 "392fb80fea7117b65f6d5dba43f3e5512974e51eed5512b87067a0a9ef8e634d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.0/cotask_0.1.0_linux_arm64.tar.gz"
      sha256 "d44b416ffcaa294e22d4a287e62b6e3b29be6244f0b9504b0e279d5ff664b6d7"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.0/cotask_0.1.0_linux_amd64.tar.gz"
      sha256 "e0d68f5871edcdfae54380f94be27a0b6343a424bb979aa2a9204ce066e6ad43"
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
