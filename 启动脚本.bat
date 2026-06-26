@echo off
chcp 65001 >nul
title 知光项目启动脚本

echo ========================================
echo    知光 (ZhiGuang) 项目一键启动
echo ========================================
echo.

echo [提示] 请确保以下服务已启动：
echo   1. MySQL 8.0 (端口 3306)
echo   2. Redis (端口 6379)
echo   3. Kafka (端口 9092)
echo   4. Elasticsearch (端口 9200)
echo   5. Canal (端口 11111)
echo.

echo 按任意键启动前端开发服务器...
pause >nul

cd /d "%~dp0zhiguang_fe"
echo.
echo [启动] 前端开发服务器 (http://localhost:5173)
echo.
call npm run dev

pause
