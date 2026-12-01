class HasuraCli < Formula
  desc "Command-line interface for Hasura GraphQL Engine"
  homepage "https://github.com/hasura/graphql-engine"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/hasura/graphql-engine/releases/download/v2.51.9/cli-hasura-darwin-arm64"
      sha256 "09dee456de970453df1843d9c1757ede2b627f45397927b496817412d0afd726"
    end

    on_intel do
      url "https://github.com/hasura/graphql-engine/releases/download/v2.51.9/cli-hasura-darwin-amd64"
      sha256 "3609c13b1c89fc077944c30eb612925973901e5033c01cb04b7d17ac3f9e35df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hasura/graphql-engine/releases/download/v2.51.9/cli-hasura-linux-arm64"
      sha256 "5eb9b7d9665a3664b4f22cc6f3cd4737f3d7a4941992d932df7fcc7266e7c0bc"
    end

    on_intel do
      url "https://github.com/hasura/graphql-engine/releases/download/v2.51.9/cli-hasura-linux-amd64"
      sha256 "c4627994ea9e8678ee8c38f2ec5d3c4ea4b027cb9df90dff08003cc00b4160fc"
    end
  end

  def install
    bin.install Dir["cli-hasura-*"].first => "hasura"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hasura version --skip-update-check")
  end
end
