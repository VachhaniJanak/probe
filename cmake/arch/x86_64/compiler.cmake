# Set flags for x86_64 architecture
set(KERNEL_FREESTANDING_FLAGS
  -ffreestanding
  -fno-builtin
  -fno-pic
  -fno-stack-protector
)

set(KERNEL_WARNING_FLAGS
  -Wall
  -Wextra
  -Winline
  -Werror
)

set(KERNEL_X86_64_FLAGS
  -mcmodel=kernel
  -mno-red-zone
  -mgeneral-regs-only
)

# default optimization flags for x86_64 architecture
if(CMAKE_BUILD_TYPE STREQUAL "Debug")
  set(KERNEL_X86_64_OPTM -g -O0)
endif() 

if(CMAKE_BUILD_TYPE STREQUAL "Release")
  set(KERNEL_X86_64_OPTM -O3)
endif() 

set(KERNEL_COMPILE_OPTIONS
  ${KERNEL_FREESTANDING_FLAGS}
  ${KERNEL_WARNING_FLAGS}
  ${KERNEL_X86_64_FLAGS}
  ${KERNEL_X86_64_OPTM}
)
