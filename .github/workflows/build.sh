#!/bin/bash
set -e

# 1. 克隆 Dobby 源码（如果还没有的话）
if [ ! -d "Dobby" ]; then
    git clone --depth=1 --branch latest https://github.com/jmpews/Dobby.git Dobby
fi

# 2. 配置 CMake
cd Dobby
mkdir -p build_android_arm64
cd build_android_arm64

cmake .. \
    -DCMAKE_TOOLCHAIN_FILE=$ANDROID_NDK_HOME/build/cmake/android.toolchain.cmake \
    -DANDROID_ABI=arm64-v8a \
    -DANDROID_PLATFORM=android-21 \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_POLICY_VERSION_MINIMUM=3.5

# 3. 编译
make -j$(nproc)

# 4. 把产物复制到仓库根目录，方便上传
cp libdobby.a ../../libdobby.a
