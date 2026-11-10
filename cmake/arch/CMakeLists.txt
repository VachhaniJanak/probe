if(NOT CMAKE_SYSTEM_PROCESSOR)
  message(FATAL_ERROR "Unknown target architecture")
endif()

# check if arch is equal to aarch64 the define KERNEL_ISA and KERNEL_CPU
if (${CMAKE_SYSTEM_PROCESSOR} STREQUAL "aarch64")
  if(NOT KERNEL_ISA)
    message(FATAL_ERROR "KERNEL_ISA is not defined for aarch64 architecture")
  endif()
  if(NOT KERNEL_CPU)
    message(FATAL_ERROR "KERNEL_CPU is not defined for aarch64 architecture")
  endif()

  message("# Kernel ISA: ${KERNEL_ISA}")
  message("# Kernel CPU: ${KERNEL_CPU}")
endif()

set(ARCH_DIR "${CMAKE_CURRENT_LIST_DIR}/${CMAKE_SYSTEM_PROCESSOR}")

include("${ARCH_DIR}/config.cmake")
include("${ARCH_DIR}/compiler.cmake")
include("${ARCH_DIR}/linker.cmake")

message("# Kernel architecture: ${ARCH_NAME}")
message("# Page size: ${ARCH_PAGE_SIZE}")
