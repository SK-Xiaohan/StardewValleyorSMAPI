@echo off
chcp 65001 >nul
title 星露谷启动选择器
color 0A

:: ==================== 在这里修改你的两个EXE路径 ====================
set "EXE1=D:\SteamLibrary\steamapps\common\Stardew Valley\Stardew Valley.exe"
set "EXE2=D:\SteamLibrary\steamapps\common\Stardew Valley\StardewModdingAPI.exe"
set "NAME1=启动原版"
set "NAME2=启动SMAPI"
:: ===================================================================

:menu
cls
echo.
echo ====================== 程序启动选择 ======================
echo.
echo  1 → 启动 %NAME1%
echo  2 → 启动 %NAME2%
echo  0 → 退出游戏
echo.
echo ==========================================================
echo.
set "choice="
set /p "choice=请输入数字选择(1/2/0)："

if "%choice%"=="0" exit

if "%choice%"=="1" (
    if not exist "%EXE1%" (
        echo 错误：未找到 %NAME1%，请检查路径！
        pause >nul
        goto menu
    )
    :: 等待程序运行结束后自动退出脚本
    start /wait "" "%EXE1%"
    exit
)

if "%choice%"=="2" (
    if not exist "%EXE2%" (
        echo 错误：未找到 %NAME2%，请检查路径！
        pause >nul
        goto menu
    )
    :: 等待程序运行结束后自动退出脚本
    start /wait "" "%EXE2%"
    exit
)

echo 输入无效，请重新选择！
pause >nul
goto menu