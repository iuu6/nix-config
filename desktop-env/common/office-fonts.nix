# 常用中文办公字体（GB/T 9704-2012 公文格式）
# 字体文件直接收录在同目录 fonts/ 下，来源：
#   https://github.com/DoveOutland/Common-Chinese-office-fonts-font-library-
#   固定于提交 0f5d77bdfad2e9bdfd03275111e2614caa88fff7（2025-05-21）
#
# 收录：仿宋_GB2312 / 楷体_GB2312 / 方正小标宋简体 / 方正黑体 / 方正楷体 /
#       宋体 / 黑体 / Times New Roman 及其 GBK、简繁等变体。
#
# 版权归各字体厂商所有；上游仓库声明仅供非商业用途使用，仅在本机安装使用。
{
  lib,
  stdenvNoCC,
}:
stdenvNoCC.mkDerivation {
  pname = "common-chinese-office-fonts";
  version = "2025-05-21";

  src = ./fonts;

  dontUnpack = true;
  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/fonts/truetype
    find "$src" -maxdepth 1 -type f \( -iname '*.ttf' -o -iname '*.ttc' -o -iname '*.otf' \) -print0 \
      | while IFS= read -r -d "" font; do
          install -m644 "$font" "$out/share/fonts/truetype/$(basename "$font")"
        done
    runHook postInstall
  '';

  meta = {
    description = "常用中文办公字体库（仿宋_GB2312、楷体_GB2312、方正小标宋、宋体、黑体、Times New Roman 等）";
    homepage = "https://github.com/DoveOutland/Common-Chinese-office-fonts-font-library-";
    license = lib.licenses.unfree;
    platforms = lib.platforms.all;
  };
}
