if(CMAKE_BUILD_TYPE STREQUAL "Debug")
  add_compile_definitions(DEBUG)
elseif(CMAKE_BUILD_TYPE STREQUAL "Release")
  add_compile_definitions(RELEASE)
endif()

message("# Build type: ${CMAKE_BUILD_TYPE}")

add_executable(${TARGET}
  ${SRC_DIR}/kernel.c
)

target_compile_options(${TARGET} PRIVATE ${KERNEL_COMPILE_OPTIONS})
target_link_options(${TARGET} PRIVATE ${KERNEL_LINKER_OPTIONS})

# Include directories
include_directories(${INC_DIR})

# Definations 
target_compile_definitions(${TARGET} PRIVATE
  ARCH=${ARCH_NAME}
  PAGESIZE=${ARCH_PAGE_SIZE}
)

# Add other modules or libraries here if needed
# add_subdirectory(${SRC_DIR}/abc)
# add_subdirectory(${SRC_DIR}/xyz)

# target_sources(${TARGET} PRIVATE
#   $<TARGET_OBJECTS:abc>
#   $<TARGET_OBJECTS:xyz>
# )



