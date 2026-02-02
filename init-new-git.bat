@echo off
chcp 65001 >nul
echo ========================================
echo 创建全新的Git仓库
echo ========================================
echo.

echo [1/6] 备份当前.git目录...
if exist .git (
    if exist .git.backup (
        echo 删除旧的备份...
        rmdir /s /q .git.backup
    )
    echo 重命名.git为.git.backup...
    ren .git .git.backup
    echo ✓ 备份完成
) else (
    echo ✓ 没有发现.git目录，跳过备份
)
echo.

echo [2/6] 初始化新的Git仓库...
git init
echo ✓ Git仓库初始化完成
echo.

echo [3/6] 创建.gitignore文件...
(
echo # dependencies
echo /node_modules
echo /.pnp
echo .pnp.js
echo.
echo # testing
echo /coverage
echo.
echo # production
echo /build
echo /dist
echo.
echo # misc
echo .DS_Store
echo .env.local
echo .env.development.local
echo .env.test.local
echo .env.production.local
echo.
echo npm-debug.log*
echo yarn-debug.log*
echo yarn-error.log*
echo.
echo # editor
echo .idea
echo .vscode
echo *.swp
echo *.swo
echo.
echo # temporary files
echo *.tmp
echo *.temp
echo temp_*
echo.
echo # OS files
echo Thumbs.db
echo.
echo # backup
echo .git.backup
echo.
echo # test files
echo *.test.html
echo test_*.html
echo test_*.js
echo check*.html
echo check*.js
echo.
echo # data backup
echo *.json
echo !package.json
echo !package-lock.json
echo.
echo # documentation archive
echo docs/archive/
) > .gitignore
echo ✓ .gitignore创建完成
echo.

echo [4/6] 添加所有文件到暂存区...
git add .
echo ✓ 文件添加完成
echo.

echo [5/6] 创建初始提交...
git commit -m "初始提交: 雪花酥管理系统 v1.0"
echo ✓ 初始提交完成
echo.

echo [6/6] 显示当前状态...
git status
echo.

echo ========================================
echo ✓ 新Git仓库创建完成！
echo ========================================
echo.
echo 接下来的步骤：
echo 1. 在GitHub上创建一个新的空仓库
echo 2. 复制新仓库的URL
echo 3. 运行以下命令连接到新仓库：
echo.
echo    git remote add origin [新仓库URL]
echo    git branch -M main
echo    git push -u origin main
echo.
echo 例如：
echo    git remote add origin https://github.com/你的用户名/新仓库名.git
echo    git branch -M main
echo    git push -u origin main
echo.
pause

