# 压差铸造设备控制系统

基于 Delphi 开发的压差铸造设备上位机控制程序，工程文件为 `DevMakeSys.dpr`。

## 目录说明

- `DevMakeSys.dpr` / `DevMakeSys.dproj`：工程文件
- `UMain.pas` / `UMain.dfm`：主界面
- `UMoulds.pas` / `UMoulds.dfm`：模具相关界面
- `Ulogin.pas` / `Ulogin.dfm`：登录界面
- `Udm.pas` / `Udm.dfm`：数据模块
- `UComm.pas`：通讯相关单元
- `snap7.pas` / `plc.pas`：PLC 通讯相关单元

## 编译说明

1. 使用 Delphi IDE 打开 `DevMakeSys.dpr`。
2. 根据本机的第三方组件安装情况调整组件的引用路径。
3. 编译生成可执行文件。

> 本仓库仅包含项目源码；第三方组件、示例程序、编译产物和文档目录未纳入版本管理。
