@echo off
chcp 65001 >nul
echo ========================================
echo 推送到新的GitHub仓库
echo ========================================
echo.

set /p REPO_URL="请输入新仓库的URL (例如: https://github.com/用户名/仓库名.git): "

if "%REPO_URL%"=="" (
    echo 错误: 仓库URL不能为空！
    pause
    exit /b 1
)

echo.
echo [1/4] 添加远程仓库...
git remote add origin %REPO_URL%
if errorlevel 1 (
    echo 警告: 远程仓库可能已存在，尝试更新...
    git remote set-url origin %REPO_URL%
)
echo ✓ 远程仓库配置完成
echo.

echo [2/4] 重命名分支为main...
git branch -M main
echo ✓ 分支重命名完成
echo.

echo [3/4] 推送到远程仓库...
git push -u origin main
if errorlevel 1 (
    echo.
    echo 错误: 推送失败！
    echo 可能的原因：
    echo 1. 仓库URL不正确
    echo 2. 没有权限访问该仓库
    echo 3. 网络连接问题
    echo.
    echo 请检查后重试
    pause
    exit /b 1
)
echo ✓ 推送完成
echo.

echo [4/4] 验证远程仓库...
git remote -v
echo.

echo ========================================
echo ✓ 成功推送到新仓库！
echo ========================================
echo.
echo 新仓库地址: %REPO_URL%
echo.
pause

