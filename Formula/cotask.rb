# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.1"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.1/cotask_0.1.1_darwin_arm64.tar.gz"
      sha256 "3c6403b3be7d9b99bbce9f8dfd87db75d9b4560f7597a2c8683e658c5b25f561"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.1/cotask_0.1.1_darwin_amd64.tar.gz"
      sha256 "baa662e6809713824a4a7811fd507b046d07e00a16fa01ddc3cc0428efe4b1d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.1/cotask_0.1.1_linux_arm64.tar.gz"
      sha256 "04f3244252615eb1d2e9d4c8f44a13390f8ec0493c4ca13e370a4502ebacef3d"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.1/cotask_0.1.1_linux_amd64.tar.gz"
      sha256 "d3b380e61e65d45da319ddcbd71adfdb1b49f097bd9a0be586abdfbddb00ba91"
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
