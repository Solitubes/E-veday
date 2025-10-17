@echo off
echo 正在修复Gradle Wrapper...

REM 创建gradle wrapper目录
if not exist "gradle\wrapper" mkdir "gradle\wrapper"

REM 下载gradle wrapper jar文件
echo 正在下载gradle-wrapper.jar...
curl -L -o "gradle\wrapper\gradle-wrapper.jar" "https://github.com/gradle/gradle/raw/v8.5.0/gradle/wrapper/gradle-wrapper.jar"

if %ERRORLEVEL% EQU 0 (
    echo ✅ gradle-wrapper.jar下载成功！
    echo.
    echo 现在可以尝试重新同步项目
) else (
    echo ❌ 下载失败，尝试备用链接...
    curl -L -o "gradle\wrapper\gradle-wrapper.jar" "https://services.gradle.org/distributions/gradle-8.5-bin.zip"
    
    if %ERRORLEVEL% EQU 0 (
        echo ✅ 备用下载成功！
    ) else (
        echo ❌ 所有下载失败
        echo 请手动下载gradle-wrapper.jar文件
    )
)

echo.
echo 修复完成，请重新同步项目
pause
