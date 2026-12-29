# Gezhe.fun 命令行工具(gezhefun)。
#
# 这是从仓库发出的模板:发版流水线(.gitlab-ci.yml 的 release:homebrew-tap)把 0.0.40、
# c6a7d899002f35d4cab0759469d9102b82d647f114dacaebc1addac60ff70c8c、de7a2c48f4e0bea78d88c8d82f2ebea06d9d5217a1fe25c96341807155106700 换成实际值,整份写进 mijifun/homebrew-gezhe 的 Formula/gezhefun.rb。
# 本地看效果(哈希取 GitHub Release 上同名 .sha256 文件里的值):
#   sed -e 's/0.0.40/0.0.29/' -e 's/c6a7d899002f35d4cab0759469d9102b82d647f114dacaebc1addac60ff70c8c/<hash>/' -e 's/de7a2c48f4e0bea78d88c8d82f2ebea06d9d5217a1fe25c96341807155106700/<hash>/' devops/homebrew/gezhefun.rb
#
# macOS 的包是通用二进制(Apple Silicon 与 Intel 同一个包),Linux 的包静态链接(musl),都没有运行时依赖。
# 包地址走 releases.gezhe.fun(桌面端安装包同一个入口),每个版本一个地址,Homebrew 的缓存不会串。
class Gezhefun < Formula
  desc "Command-line client for Gezhe.fun, an AI music generation platform"
  homepage "https://docs.gezhe.fun"
  # 地址里的版本段不够规整,Homebrew 自己解析会出错,这里显式给
  version "0.0.40"

  if OS.mac?
    url "https://releases.gezhe.fun/releases/download/v#{version}/gezhefun-#{version}-universal-apple-darwin.tar.gz"
    sha256 "c6a7d899002f35d4cab0759469d9102b82d647f114dacaebc1addac60ff70c8c"
  else
    url "https://releases.gezhe.fun/releases/download/v#{version}/gezhefun-#{version}-x86_64-unknown-linux-musl.tar.gz"
    sha256 "de7a2c48f4e0bea78d88c8d82f2ebea06d9d5217a1fe25c96341807155106700"
  end

  def install
    bin.install "gezhefun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gezhefun --version")
  end
end
