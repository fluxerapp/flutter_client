cmake_minimum_required(VERSION 3.13)
project(runner LANGUAGES CXX)

set(BINARY_NAME "fluxer_oxygen")

cmake_policy(SET CMP0063 NEW)

set(CMAKE_INSTALL_RPATH "$ORIGIN/lib")

if(FLUTTER_TARGET_PLATFORM_SYSROOT)
  set(CMAKE_SYSROOT ${FLUTTER_TARGET_PLATFORM_SYSROOT})
  set(CMAKE_FIND_ROOT_PATH ${CMAKE_SYSROOT})
  set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
  set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)
  set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
  set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
endif()

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  set(CMAKE_BUILD_TYPE "Debug" CACHE
    STRING "Flutter build mode" FORCE)
  set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS
    "Debug" "Profile" "Release")
endif()

include(CheckCXXCompilerFlag)
check_cxx_compiler_flag(-Wunused-but-set-global HAS_WUNUSED_BUT_SET_GLOBAL)

function(APPLY_STANDARD_SETTINGS TARGET)
  target_compile_features(${TARGET} PUBLIC cxx_std_14)
  target_compile_options(${TARGET} PRIVATE -Wall -Werror)
  # Third-party plugin sources trip these diagnostics under newer clang.
  target_compile_options(${TARGET} PRIVATE -Wno-error=deprecated-declarations)
  if(HAS_WUNUSED_BUT_SET_GLOBAL)
    target_compile_options(${TARGET} PRIVATE -Wno-error=unused-but-set-global)
  endif()
  target_compile_options(${TARGET} PRIVATE "$<$<NOT:$<CONFIG:Debug>>:-O3>")
  target_compile_definitions(${TARGET} PRIVATE "$<$<NOT:$<CONFIG:Debug>>:NDEBUG>")
endfunction()

set(FLUTTER_MANAGED_DIR "${CMAKE_CURRENT_SOURCE_DIR}/flutter")
add_subdirectory(${FLUTTER_MANAGED_DIR})

# The channel is the APP_ENVIRONMENT dart define, defaulting to stable like
# AppBuildConfig.environment. Ids and names follow the macOS bundles and must
# match linuxApplicationIdFor in
# lib/core/desktop/linux/desktop_integration.dart, which checks the id at
# startup. The Flutter tool configures on every build, so a channel switch in
# the same build directory takes effect.
get_directory_property(FLUTTER_TOOL_ENVIRONMENT DIRECTORY "${FLUTTER_MANAGED_DIR}"
  DEFINITION FLUTTER_TOOL_ENVIRONMENT)
list(FILTER FLUTTER_TOOL_ENVIRONMENT INCLUDE REGEX "^DART_DEFINES=")
string(REGEX REPLACE "^DART_DEFINES=" "" DART_DEFINES "${FLUTTER_TOOL_ENVIRONMENT}")
string(REPLACE "," ";" DART_DEFINES "${DART_DEFINES}")
set(APP_ENVIRONMENT "stable")
set(OXYGEN_LOCAL_LINUX OFF)
foreach(DART_DEFINE IN LISTS DART_DEFINES)
  execute_process(COMMAND sh -c "printf %s \"$0\" | base64 --decode" "${DART_DEFINE}"
    OUTPUT_VARIABLE DECODED_DEFINE RESULT_VARIABLE DECODE_RESULT)
  if(NOT DECODE_RESULT EQUAL 0)
    message(FATAL_ERROR "Cannot decode dart define ${DART_DEFINE}")
  endif()
  if(DECODED_DEFINE MATCHES "^APP_ENVIRONMENT=(.*)$")
    set(APP_ENVIRONMENT "${CMAKE_MATCH_1}")
  elseif(DECODED_DEFINE STREQUAL "OXYGEN_LOCAL_LINUX=true")
    set(OXYGEN_LOCAL_LINUX ON)
  endif()
endforeach()
if(APP_ENVIRONMENT STREQUAL "canary")
  set(APPLICATION_ID "com.fluxer.oxygen.canary")
  set(APPLICATION_NAME "Fluxer Oxygen Canary")
elseif(APP_ENVIRONMENT STREQUAL "beta")
  set(APPLICATION_ID "com.fluxer.oxygen")
  set(APPLICATION_NAME "Fluxer Oxygen Beta")
else()
  set(APPLICATION_ID "com.fluxer.oxygen")
  set(APPLICATION_NAME "Fluxer Oxygen")
endif()
if(OXYGEN_LOCAL_LINUX AND APP_ENVIRONMENT STREQUAL "canary")
  set(APPLICATION_ID "com.fluxer.oxygen.custom")
  set(APPLICATION_NAME "Fluxer Oxygen Local")
endif()
configure_file("runner/resources/application.desktop.in"
  "${CMAKE_CURRENT_BINARY_DIR}/${APPLICATION_ID}.desktop" @ONLY)

find_package(PkgConfig REQUIRED)
pkg_check_modules(GTK REQUIRED IMPORTED_TARGET gtk+-3.0)

add_subdirectory("runner")

add_dependencies(${BINARY_NAME} flutter_assemble)

set_target_properties(${BINARY_NAME}
  PROPERTIES
  RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/intermediates_do_not_run"
)


include(flutter/generated_plugins.cmake)


set(BUILD_BUNDLE_DIR "${PROJECT_BINARY_DIR}/bundle")
if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
  set(CMAKE_INSTALL_PREFIX "${BUILD_BUNDLE_DIR}" CACHE PATH "..." FORCE)
endif()

install(CODE "
  file(REMOVE_RECURSE \"${BUILD_BUNDLE_DIR}/\")
  " COMPONENT Runtime)

set(INSTALL_BUNDLE_DATA_DIR "${CMAKE_INSTALL_PREFIX}/data")
set(INSTALL_BUNDLE_LIB_DIR "${CMAKE_INSTALL_PREFIX}/lib")

install(TARGETS ${BINARY_NAME} RUNTIME DESTINATION "${CMAKE_INSTALL_PREFIX}"
  COMPONENT Runtime)

install(FILES "${FLUTTER_ICU_DATA_FILE}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}"
  COMPONENT Runtime)

install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/runner/resources/app_icon.png"
  DESTINATION "${INSTALL_BUNDLE_DATA_DIR}" COMPONENT Runtime)

install(FILES "${CMAKE_CURRENT_BINARY_DIR}/${APPLICATION_ID}.desktop"
  DESTINATION "${INSTALL_BUNDLE_DATA_DIR}" COMPONENT Runtime)

install(FILES "${FLUTTER_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
  COMPONENT Runtime)

# install(TARGETS), unlike install(FILES), replaces the build-tree RUNPATH
# with INSTALL_RPATH.
foreach(plugin ${FLUTTER_PLUGIN_LIST})
  list(REMOVE_ITEM PLUGIN_BUNDLED_LIBRARIES "$<TARGET_FILE:${plugin}_plugin>")
  set_target_properties(${plugin}_plugin PROPERTIES INSTALL_RPATH "$ORIGIN")
  install(TARGETS ${plugin}_plugin LIBRARY DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
    COMPONENT Runtime)
endforeach(plugin)

foreach(bundled_library ${PLUGIN_BUNDLED_LIBRARIES})
  install(FILES "${bundled_library}"
    DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
    COMPONENT Runtime)
endforeach(bundled_library)

set(NATIVE_ASSETS_DIR "${PROJECT_BUILD_DIR}native_assets/linux/")
install(DIRECTORY "${NATIVE_ASSETS_DIR}"
   DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
   COMPONENT Runtime)

set(FLUTTER_ASSET_DIR_NAME "flutter_assets")
install(CODE "
  file(REMOVE_RECURSE \"${INSTALL_BUNDLE_DATA_DIR}/${FLUTTER_ASSET_DIR_NAME}\")
  " COMPONENT Runtime)
install(DIRECTORY "${PROJECT_BUILD_DIR}/${FLUTTER_ASSET_DIR_NAME}"
  DESTINATION "${INSTALL_BUNDLE_DATA_DIR}" COMPONENT Runtime)

if(NOT CMAKE_BUILD_TYPE MATCHES "Debug")
  install(FILES "${AOT_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
    COMPONENT Runtime)
endif()
