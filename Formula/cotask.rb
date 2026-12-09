# This file is written by the "CLI release" workflow of wanggang316/cotask.
# Edit scripts/cli-formula.sh there instead: a change here is overwritten by
# the next release.
class Cotask < Formula
  desc "Command-line client and agent daemon for the Cotask task manager"
  homepage "https://github.com/wanggang316/cotask"
  version "0.1.6"

  livecheck do
    url "https://github.com/wanggang316/cotask/releases"
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.6/cotask_0.1.6_darwin_arm64.tar.gz"
      sha256 "6b202dbc19f92328e6539625750b6e6592949158e58162f3e18bc8b939fef289"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.6/cotask_0.1.6_darwin_amd64.tar.gz"
      sha256 "da70cead3b816b14c40364deb2d190894800d1dc6aa2a11da476ba880e2a7f6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.6/cotask_0.1.6_linux_arm64.tar.gz"
      sha256 "23b37abd44b1dcc0555a7d1f6281dee961a6ba74ab39371cf1751575691b5e04"
    end
    on_intel do
      url "https://github.com/wanggang316/cotask/releases/download/cli-v0.1.6/cotask_0.1.6_linux_amd64.tar.gz"
      sha256 "dcfe4c99c28dc32be93415e048297487f7af79be8bc4c08dec776f9d8dc8028a"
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
