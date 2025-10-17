# 🚀 使用Gitpod构建APK

## 步骤

### 1. 访问Gitpod
- 网址：https://gitpod.io
- 用GitHub账号登录

### 2. 打开项目
- 在Gitpod中输入你的仓库地址：
  ```
  https://gitpod.io/#https://github.com/Solitubes/E-veday
  ```

### 3. 等待环境准备
- Gitpod会自动创建云端开发环境
- 等待几分钟让环境完全加载

### 4. 构建APK
在Gitpod的终端中运行：
```bash
# 给gradlew执行权限
chmod +x ./gradlew

# 构建Debug APK
./gradlew assembleDebug

# 构建Release APK
./gradlew assembleRelease
```

### 5. 下载APK
- 构建完成后，APK文件位于：
  - `app/build/outputs/apk/debug/app-debug.apk`
  - `app/build/outputs/apk/release/app-release.apk`
- 右键点击文件选择下载

## 优势
- ✅ 完全免费
- ✅ 无需配置本地环境
- ✅ 云端IDE，功能完整
- ✅ 支持文件下载
