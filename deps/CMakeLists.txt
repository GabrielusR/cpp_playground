cmake_minimum_required(VERSION 3.31)
project(libs LANGUAGES CXX)

set(INCLUDE_DIR "${PROJECT_SOURCE_DIR}/include")
set(SOURCE_DIR "${PROJECT_SOURCE_DIR}/src")

if(NOT LIB_TYPE)
	set(LIB_TYPE STATIC CACHE STRING "Compiling libs statically by default." FORCE)
endif()

add_library(bintree ${LIB_TYPE} "${SOURCE_DIR}/bintree.cpp" "${INCLUDE_DIR}/bintree.h")
target_include_directories(bintree PUBLIC "${INCLUDE_DIR}")
target_compile_definitions(bintree PRIVATE $<$<CONFIG:Debug>:YDEBUG> $<$<CONFIG:Release>:NDEBUG>)

#TODO Add targets to the other libraries.
