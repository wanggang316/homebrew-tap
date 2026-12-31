# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.12"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.12/cotask_0.1.12_darwin_arm64.tar.gz"
      sha256 "57244726fc58f6bd1b3575a4902781bef475f6862a6a009f7de9d42f2491edd4"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.12/cotask_0.1.12_darwin_amd64.tar.gz"
      sha256 "1690b0dbb57218353dfb8212b8a44fb0666745884e22342fb826729cc5d8a3d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.12/cotask_0.1.12_linux_arm64.tar.gz"
      sha256 "aee8b0a9b52bcf8a1882cc00b632236fe2facc9c87b1ab97cff4ff246f65ed15"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.12/cotask_0.1.12_linux_amd64.tar.gz"
      sha256 "ce0e21d45d425e8f6bdd7730bed557456044832ad4f30deee37cff6c66a7a707"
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
