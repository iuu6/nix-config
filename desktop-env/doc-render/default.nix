{ pkgs, ... }:
{
  # 公文 skill 的 render（docx → PDF → 逐页图片）用的轻量链路：
  #   AbiWord 转 PDF + Poppler 的 pdftoppm 渲染图片。
  # 替代 LibreOffice（约 507 MiB 下载 / 1.6 GiB 闭包）。
  #
  # 实测 AbiWord 3.0.7 能正确还原页边距、行距、对齐、表格框线、页眉页脚与分页；
  # 已知局限：PAGE 域不会自动重算（多页文档页码可能都显示第 1 页的缓存值），
  # 复杂图形/文本框的还原也不如 LibreOffice。
  environment.systemPackages = with pkgs; [
    abiword
    poppler-utils
  ];
}
