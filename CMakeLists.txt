cmake_minimum_required(VERSION 4.4)

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS TRUE)

set(CMAKE_PROJECT_NAME kernel_img)
set(TARGET ${CMAKE_PROJECT_NAME})

project(${CMAKE_PROJECT_NAME} LANGUAGES C ASM)

if(NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE "Debug" 
  CACHE STRING "Choose build type: Debug or Release" FORCE)
endif()

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")

set(BUILD_DIR         "${CMAKE_BINARY_DIR}")
set(MAIN_DIR          "${CMAKE_SOURCE_DIR}/main")
set(INC_DIR           "${MAIN_DIR}/inc")
set(SRC_DIR           "${MAIN_DIR}/src")

set(LINKER_SCRIPT     "${SRC_DIR}/arch/${KERNEL_ARCH}/linker.ld")

include(cmake/toolchains/${KERNEL_ARCH}.cmake)
include(cmake/arch/CMakeLists.txt)

add_subdirectory(${MAIN_DIR})
