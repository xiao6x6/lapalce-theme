@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo  上传 LAPLACE 主题到 GitHub
echo  请先在 https://github.com/new 新建一个 Public 仓库
echo  注意：GitHub 推送需要 Personal Access Token，不是登录密码
echo ============================================
set /p REPO=粘贴仓库地址(https://github.com/用户名/仓库.git):
if "%REPO%"=="" goto end

git init
git add .
git commit -m "add lapalce chat themes"
git branch -M main
git remote remove origin 2>nul
git remote add origin "%REPO%"
git push -u origin main

echo.
echo 完成后，用 jsDelivr 地址（推荐）：
echo https://cdn.jsdelivr.net/gh/用户名/仓库@main/theme1.css
echo 备用 raw 地址：
echo https://raw.githubusercontent.com/用户名/仓库/main/theme1.css
:end
pause
