@echo off
echo 正在手动下载Gradle 8.5...

REM 创建Gradle目录
if not exist "%USERPROFILE%\.gradle\wrapper\dists\gradle-8.5-bin" mkdir "%USERPROFILE%\.gradle\wrapper\dists\gradle-8.5-bin"

REM 下载Gradle文件
echo 正在从腾讯云镜像下载...
curl -L -o "%USERPROFILE%\.gradle\wrapper\dists\gradle-8.5-bin\gradle-8.5-bin.zip" "https://mirrors.cloud.tencent.com/gradle/gradle-8.5-bin.zip"

if %ERRORLEVEL% EQU 0 (
    echo ✅ Gradle下载成功！
    echo 文件位置: %USERPROFILE%\.gradle\wrapper\dists\gradle-8.5-bin\gradle-8.5-bin.zip
    echo.
    echo 现在可以在Android Studio中重新同步项目
) else (
    echo ❌ 下载失败，尝试其他镜像...
    echo 正在从阿里云镜像下载...
    curl -L -o "%USERPROFILE%\.gradle\wrapper\dists\gradle-8.5-bin\gradle-8.5-bin.zip" "https://maven.aliyun.com/repository/gradle-plugin/gradle-8.5-bin.zip"
    
    if %ERRORLEVEL% EQU 0 (
        echo ✅ Gradle下载成功！
    ) else (
        echo ❌ 所有镜像下载失败
        echo 请手动下载: https://mirrors.cloud.tencent.com/gradle/gradle-8.5-bin.zip
        echo 保存到: %USERPROFILE%\.gradle\wrapper\dists\gradle-8.5-bin\
    )
)

pause
