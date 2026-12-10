@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo  上传 LAPLACE 主题到 Gitee
echo  请先在 Gitee 新建一个【公开】仓库
echo ============================================
set /p REPO=粘贴仓库地址(https://gitee.com/用户名/仓库.git):
if "%REPO%"=="" goto end

git init
git add .
git commit -m "add lapalce chat themes"
git branch -M master
git remote remove origin 2>nul
git remote add origin "%REPO%"
git push -u origin master

echo.
echo 完成。raw 地址形如：
echo https://gitee.com/用户名/仓库/raw/master/theme1.css
:end
pause
