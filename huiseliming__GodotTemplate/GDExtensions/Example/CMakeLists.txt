cmake_minimum_required(VERSION 3.23)

set(GDEXTENSION_NAME "example")

project("GDE-${GDEXTENSION_NAME}")

if(NOT EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/godot-cpp")
    file(DOWNLOAD
        "https://codeload.github.com/godotengine/godot-cpp/zip/refs/tags/godot-4.1.1-stable"
        ${CMAKE_CURRENT_SOURCE_DIR}/godot-cpp-godot-4.1.1-stable.zip
        SHOW_PROGRESS
    )
    execute_process(COMMAND
        ${CMAKE_COMMAND} -E tar xzf ${CMAKE_CURRENT_SOURCE_DIR}/godot-cpp-godot-4.1.1-stable.zip
        WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
    )
    file(RENAME ${CMAKE_CURRENT_SOURCE_DIR}/godot-cpp-godot-4.1.1-stable ${CMAKE_CURRENT_SOURCE_DIR}/godot-cpp)
endif()

add_subdirectory(godot-cpp)

if("${CMAKE_BUILD_TYPE}" STREQUAL "")
	set(CMAKE_BUILD_TYPE Debug)
endif()

if (NOT DEFINED BITS)
  math(EXPR BITS "8*${CMAKE_SIZEOF_VOID_P}")
endif()

file(GLOB_RECURSE SOURCES src/*.h* src/*.c*)

add_library(${GDEXTENSION_NAME} SHARED ${SOURCES})

target_link_libraries(${GDEXTENSION_NAME} PRIVATE godot::cpp)

set_target_properties(${GDEXTENSION_NAME} PROPERTIES CXX_STANDARD 20)

set(GDEXTENSION_ENTRY_POINT ${GDEXTENSION_NAME})
configure_file(${CMAKE_CURRENT_SOURCE_DIR}/../gdextention.in ${CMAKE_CURRENT_SOURCE_DIR}/../../Game/gdextentions/${GDEXTENSION_NAME}.gdextension)

set_target_properties(${GDEXTENSION_NAME} PROPERTIES RUNTIME_OUTPUT_DIRECTORY_DEBUG ${CMAKE_CURRENT_SOURCE_DIR}/../../Game/bin)
set_target_properties(${GDEXTENSION_NAME} PROPERTIES RUNTIME_OUTPUT_DIRECTORY_RELEASE ${CMAKE_CURRENT_SOURCE_DIR}/../../Game/bin)
set_target_properties(${GDEXTENSION_NAME} PROPERTIES ARCHIVE_OUTPUT_DIRECTORY_DEBUG ${CMAKE_CURRENT_SOURCE_DIR}/../../Game/bin)
set_target_properties(${GDEXTENSION_NAME} PROPERTIES ARCHIVE_OUTPUT_DIRECTORY_RELEASE ${CMAKE_CURRENT_SOURCE_DIR}/../../Game/bin)
set_target_properties(${GDEXTENSION_NAME} PROPERTIES LIBRARY_OUTPUT_DIRECTORY_DEBUG ${CMAKE_CURRENT_SOURCE_DIR}/../../Game/bin)
set_target_properties(${GDEXTENSION_NAME} PROPERTIES LIBRARY_OUTPUT_DIRECTORY_RELEASE ${CMAKE_CURRENT_SOURCE_DIR}/../../Game/bin)

# set_target_properties(${GDEXTENSION_NAME} PROPERTIES PREFIX "PREFIX")
string(TOLOWER "${CMAKE_SYSTEM_NAME}.${CMAKE_BUILD_TYPE}.${BITS}" GDEXTENSION_SUFFIX)
set_target_properties(${GDEXTENSION_NAME} PROPERTIES OUTPUT_NAME "${GDEXTENSION_NAME}.${GDEXTENSION_SUFFIX}")
# set_target_properties(${GDEXTENSION_NAME} PROPERTIES SUFFIX "SUFFIX")
