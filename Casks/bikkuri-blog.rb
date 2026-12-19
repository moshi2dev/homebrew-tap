cask "bikkuri-blog" do
  version "0.1.1"
  sha256 "36b43a7d5f3948267bcebade05e1343aaca533134e07a90692b420184ac09c53"

  url "https://github.com/moshi2dev/bikkuri.blog/releases/download/desktop-v#{version}/bikkuri.blog_0.1.1_aarch64.dmg"
  name "bikkuri.blog"
  desc "Generative UI blog client for Nostr"
  homepage "https://github.com/moshi2dev/bikkuri.blog"

  depends_on arch: :arm64

  app "bikkuri.blog.app"

  caveats <<~EOS
    bikkuri.blog is not signed. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine "#{appdir}/bikkuri.blog.app"
  EOS
end
