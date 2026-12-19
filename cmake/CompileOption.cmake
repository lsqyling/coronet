# ============================================================
# Compiler options for coronet
# ============================================================

# Require C++20 as a target-level feature (works regardless of include order)
target_compile_features(coronet PUBLIC cxx_std_20)

# MSVC needs /EHsc for C++ exception handling; Applied at target level (PUBLIC)
# so consumers inherit EHsc too, but extern deps (googletest, benchmark) are
# not affected.  Warning flags stay PRIVATE so they are not forced on consumers.
target_compile_options(coronet PUBLIC
    $<$<CXX_COMPILER_ID:MSVC>:/EHsc>
)
target_compile_options(coronet PRIVATE
    $<$<CXX_COMPILER_ID:GNU,Clang>:-Wall -Wextra>
)

if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE "Release")
    message(NOTICE "Setting default CMAKE_BUILD_TYPE to Release")
endif()
message(NOTICE "Build type: ${CMAKE_BUILD_TYPE}")


# Release build optimizations
if(CMAKE_BUILD_TYPE STREQUAL "Release")
    # -march=native 会把构建机的指令集（AVX-512 等）写进二进制，
    # 分发包（vcpkg 等）必须在其它 CPU 上运行，故改为显式选项，默认关闭。
    if(CORONET_NATIVE_ARCH)
        target_compile_options(coronet PRIVATE $<$<CXX_COMPILER_ID:GNU,Clang>:-march=native>)
    endif()
    # Enable LTO when available
    include(CheckIPOSupported)
    check_ipo_supported(RESULT ipo_supported OUTPUT ipo_output)
    if(ipo_supported)
        set(CMAKE_INTERPROCEDURAL_OPTIMIZATION TRUE)
    endif()
endif()

# MSVC: UTF-8 for Chinese comments in source files
target_compile_options(coronet PUBLIC
        $<$<CXX_COMPILER_ID:MSVC>:/utf-8>
)
# NOTE: CMAKE_EXPORT_COMPILE_COMMANDS is set in the top-level CMakeLists.txt
