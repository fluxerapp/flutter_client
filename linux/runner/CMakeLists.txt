cmake_minimum_required(VERSION 3.13)
project(runner LANGUAGES CXX)

add_executable(${BINARY_NAME}
  "launcher_badge.cc"
  "main.cc"
  "my_application.cc"
  "${FLUTTER_MANAGED_DIR}/generated_plugin_registrant.cc"
)

apply_standard_settings(${BINARY_NAME})

add_definitions(-DAPPLICATION_ID="${APPLICATION_ID}")
add_definitions(-DAPPLICATION_NAME="${APPLICATION_NAME}")

# libflutter_linux_gtk.so exports part of LLVM libunwind, which interposes libgcc_s for
# Rust plugins and mixes two unwinders, so any panic or backtrace crashes. Binding
# libgcc_s first keeps every _Unwind_* call in one implementation.
target_link_libraries(${BINARY_NAME} PRIVATE "-Wl,--push-state,--no-as-needed,-lgcc_s,--pop-state")
target_link_libraries(${BINARY_NAME} PRIVATE flutter)
target_link_libraries(${BINARY_NAME} PRIVATE PkgConfig::GTK)

target_include_directories(${BINARY_NAME} PRIVATE "${CMAKE_SOURCE_DIR}")
