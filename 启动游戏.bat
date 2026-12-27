@echo off
chcp 65001 >nul
cd /d %~dp0
echo ==============================
echo   双人篮球场 本地启动
echo ==============================
rem 优先启动本地静态服务器（推荐，兼容性最好）
where python >nul 2>nul
if %errorlevel%==0 (
  echo 检测到 Python，启动 http://localhost:8080 ...
  start "" http://localhost:8080/index.html
  python -m http.server 8080
  goto :eof
)
where py >nul 2>nul
if %errorlevel%==0 (
  echo 检测到 Python(py)，启动 http://localhost:8080 ...
  start "" http://localhost:8080/index.html
  py -m http.server 8080
  goto :eof
)
echo 未检测到 Python，改为直接用默认浏览器打开 index.html
echo （本包已内联 three.js，双击 index.html 也可以直接运行）
start "" index.html
pause
