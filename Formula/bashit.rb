class Bashit < Formula
  desc "Translate natural language into a shell command, replace the line in place"
  homepage "https://github.com/dnivra26/bashit"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnivra26/bashit/releases/download/v#{version}/bashit-aarch64-apple-darwin.tar.gz"
      sha256 "292daad856e8cbde4d2ea9c52497488e7886cd60adf13a350a070942ab108ae1"
    end
    on_intel do
      url "https://github.com/dnivra26/bashit/releases/download/v#{version}/bashit-x86_64-apple-darwin.tar.gz"
      sha256 "6052f7ae48955274c8d8092449fc88c21beffc032ef313578f41f2f42d1eec58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnivra26/bashit/releases/download/v#{version}/bashit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6f53f2dd5c94f304f4bb295bdd7d7481d24ec03016cd4a0d9002f8d70301ee24"
    end
    on_intel do
      url "https://github.com/dnivra26/bashit/releases/download/v#{version}/bashit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2eece9bb85bdd8877222d9118c01b56403b069c246d7bdb2ac922fcc73d7c370"
    end
  end

  def install
    bin.install "bashit"
    (share/"bashit").install "bashit.zsh"
  end

  def caveats
    <<~EOS
      To enable the Ctrl+G inline-replacement widget, add this line to ~/.zshrc:

        source #{share}/bashit/bashit.zsh

      Configure with environment variables:

        export OPENAI_API_KEY=sk-...
        # optional:
        # export OPENAI_BASE_URL=https://api.openai.com/v1
        # export OPENAI_MODEL=gpt-4o-mini
    EOS
  end

  test do
    assert_match "missing API key", shell_output("#{bin}/bashit hello 2>&1", 1)
  end
end
