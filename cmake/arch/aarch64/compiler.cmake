# Set flags for aarch64 architecture
set(KERNEL_FREESTANDING_FLAGS
  -ffreestanding
  -nostartfiles
  -fno-builtin
)

set(KERNEL_WARNING_FLAGS
  -Wall
  -Wextra
  -Winline
  -Werror
)

set(KERNEL_AARCH64_FLAGS
  -mcmodel=large
  -mstrict-align
  -march=${KERNEL_ISA}
  -mcpu=${KERNEL_CPU}
)

# default optimization flags for aarch64 architecture
if(CMAKE_BUILD_TYPE STREQUAL "Debug")
  set(KERNEL_AARCH64_OPTM -g -O0)
endif() 

if(CMAKE_BUILD_TYPE STREQUAL "Release")
  set(KERNEL_AARCH64_OPTM -O3)
endif() 

set(KERNEL_COMPILE_OPTIONS
  ${KERNEL_FREESTANDING_FLAGS}
  ${KERNEL_WARNING_FLAGS}
  ${KERNEL_AARCH64_FLAGS}
  ${KERNEL_AARCH64_OPTM}
)
