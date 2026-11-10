set(CMAKE_SYSTEM_NAME       Generic)
set(CMAKE_SYSTEM_PROCESSOR  aarch64)

set(TOOLCHAIN_PREFIX        aarch64-elf-)

set(CMAKE_C_COMPILER        ${TOOLCHAIN_PREFIX}gcc)
set(CMAKE_CXX_COMPILER      ${TOOLCHAIN_PREFIX}g++)
set(CMAKE_ASM_COMPILER      ${TOOLCHAIN_PREFIX}gcc)
set(CMAKE_AR                ${TOOLCHAIN_PREFIX}ar)
set(CMAKE_RANLIB            ${TOOLCHAIN_PREFIX}ranlib)
set(CMAKE_OBJCOPY           ${TOOLCHAIN_PREFIX}objcopy)
set(CMAKE_OBJDUMP           ${TOOLCHAIN_PREFIX}objdump)
set(CMAKE_READELF           ${TOOLCHAIN_PREFIX}readelf)
set(CMAKE_LINKER            ${TOOLCHAIN_PREFIX}ld)  

# CMake from trying to run target executables on your host
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)
