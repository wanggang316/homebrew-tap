# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.11"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.11/cotask_0.1.11_darwin_arm64.tar.gz"
      sha256 "e599b13cbafb69bb0db91b1bc6781360b6c35a94da5c7d2159c6e1dbbd9ec4cb"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.11/cotask_0.1.11_darwin_amd64.tar.gz"
      sha256 "1650658989c811b94feba9f5ba30af7ec94f3688113ec9f16daa3d00d4f08101"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.11/cotask_0.1.11_linux_arm64.tar.gz"
      sha256 "e3cdf0ed222f87d19c4b7081abd8af24c9335f79acee03a3150ce813f840cb2b"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.11/cotask_0.1.11_linux_amd64.tar.gz"
      sha256 "66a10b83edb56cd8ecdc3c4a2853129767978e27ab30fbfe3fcacc9e72e2eb45"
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
