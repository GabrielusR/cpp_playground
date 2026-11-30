cmake_minimum_required(VERSION 3.31)
project(cpp-playground LANGUAGES CXX)

if(NOT CMAKE_BUILD_TYPE)
	set(CMAKE_BUILD_TYPE Debug CACHE STRING "Define CMAKE_BUILD_TYPE: Debug|Release" FORCE)
endif()

if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
	add_compile_options(-Wall -Wextra -pedantic)
elseif(MSVC)
	add_compile_options(/W4)
endif()

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(NOT ACTIVE_LIB)
	set(ACTIVE_LIB "bintree" CACHE STRING "Linking by default to libbintree" FORCE)
endif()

add_subdirectory(deps)

set(INCLUDE_DIR "${PROJECT_SOURCE_DIR}/include")
file(GLOB_RECURSE INCLUDE_FILES "${INCLUDE_DIR}/*.h")

set(SOURCE_DIR "${PROJECT_SOURCE_DIR}/src")
file(GLOB_RECURSE SOURCE_FILES "${SOURCE_DIR}/*.cpp")

add_executable(play ${SOURCE_FILES} ${INCLUDE_FILES})
target_include_directories(play PRIVATE "${INCLUDE_DIR}")
target_compile_definitions(play PRIVATE "${ACTIVE_LIB}" $<$<CONFIG:Debug>:YDEBUG> $<$<CONFIG:Release>:NDEBUG>)
target_link_libraries(play PRIVATE "${ACTIVE_LIB}") 
