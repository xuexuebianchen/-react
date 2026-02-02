@echo off
chcp 65001 >nul
echo ========================================
echo 安全清理项目无用文件
echo ========================================
echo.
echo 警告：此操作将删除以下文件：
echo.
echo [临时文件]
echo - temp_listening.txt
echo - temp_netstat.txt
echo - temp_port.txt
echo - 错误提示.txt
echo.
echo [测试HTML文件]
echo - check_orders.html
echo - detailed_test.html
echo - order_migration_new.html
echo - test_filter.html
echo - test_migration.html
echo - update-production-list.html
echo.
echo [测试JS脚本]
echo - checkMaterials.js
echo - findFamilyBoxOrders.js
echo - test_migration.js
echo - update-orders.js
echo.
echo [数据备份文件]
echo - snowflake-data-2026-01-24.json
echo.
echo [抖音相关文件夹]
echo - 新建文件夹\ (20个截图文件)
echo.
echo ========================================
echo.
set /p CONFIRM="确认删除以上文件吗？(输入 YES 继续): "

if not "%CONFIRM%"=="YES" (
    echo 操作已取消
    pause
    exit /b 0
)

echo.
echo [1/5] 删除临时文件...
if exist temp_listening.txt del /f /q temp_listening.txt && echo ✓ 已删除 temp_listening.txt
if exist temp_netstat.txt del /f /q temp_netstat.txt && echo ✓ 已删除 temp_netstat.txt
if exist temp_port.txt del /f /q temp_port.txt && echo ✓ 已删除 temp_port.txt
if exist 错误提示.txt del /f /q 错误提示.txt && echo ✓ 已删除 错误提示.txt
echo.

echo [2/5] 删除测试HTML文件...
if exist check_orders.html del /f /q check_orders.html && echo ✓ 已删除 check_orders.html
if exist detailed_test.html del /f /q detailed_test.html && echo ✓ 已删除 detailed_test.html
if exist order_migration_new.html del /f /q order_migration_new.html && echo ✓ 已删除 order_migration_new.html
if exist test_filter.html del /f /q test_filter.html && echo ✓ 已删除 test_filter.html
if exist test_migration.html del /f /q test_migration.html && echo ✓ 已删除 test_migration.html
if exist update-production-list.html del /f /q update-production-list.html && echo ✓ 已删除 update-production-list.html
echo.

echo [3/5] 删除测试JS脚本...
if exist checkMaterials.js del /f /q checkMaterials.js && echo ✓ 已删除 checkMaterials.js
if exist findFamilyBoxOrders.js del /f /q findFamilyBoxOrders.js && echo ✓ 已删除 findFamilyBoxOrders.js
if exist test_migration.js del /f /q test_migration.js && echo ✓ 已删除 test_migration.js
if exist update-orders.js del /f /q update-orders.js && echo ✓ 已删除 update-orders.js
echo.

echo [4/5] 删除数据备份文件...
if exist snowflake-data-2026-01-24.json del /f /q snowflake-data-2026-01-24.json && echo ✓ 已删除 snowflake-data-2026-01-24.json
echo.

echo [5/5] 删除抖音相关文件夹...
if exist 新建文件夹 (
    rmdir /s /q 新建文件夹
    echo ✓ 已删除 新建文件夹\ 及其所有内容
)
echo.

echo ========================================
echo ✓ 清理完成！
echo ========================================
echo.
echo 已删除的文件类型：
echo - 4个临时文件
echo - 6个测试HTML文件
echo - 4个测试JS脚本
echo - 1个数据备份文件
echo - 1个文件夹（含20个截图）
echo.
echo 总计：约36个文件
echo.
pause

