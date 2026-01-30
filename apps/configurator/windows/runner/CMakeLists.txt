cmake_minimum_required(VERSION 3.14)
project(runner LANGUAGES CXX)

# Define the application target. To change its name, change BINARY_NAME in the
# top-level CMakeLists.txt, not the value here, or `flutter run` will no longer
# work.
#
# Any new source files that you add to the application should be added here.
add_executable(${BINARY_NAME} WIN32
  "flutter_window.cpp"
  "main.cpp"
  "utils.cpp"
  "win32_window.cpp"
  "${FLUTTER_MANAGED_DIR}/generated_plugin_registrant.cc"
  "Runner.rc"
  "runner.exe.manifest"
)

# Apply the standard set of build settings. This can be removed for applications
# that need different build settings.
apply_standard_settings(${BINARY_NAME})

# Add preprocessor definitions for the build version.
target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION=\"${FLUTTER_VERSION}\"")
target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_MAJOR=${FLUTTER_VERSION_MAJOR}")
target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_MINOR=${FLUTTER_VERSION_MINOR}")
target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_PATCH=${FLUTTER_VERSION_PATCH}")
target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_BUILD=${FLUTTER_VERSION_BUILD}")

# Disable Windows macros that collide with C++ standard library functions.
target_compile_definitions(${BINARY_NAME} PRIVATE "NOMINMAX")

# Add dependency libraries and include directories. Add any application-specific
# dependencies here.
target_link_libraries(${BINARY_NAME} PRIVATE flutter flutter_wrapper_app)
target_link_libraries(${BINARY_NAME} PRIVATE "dwmapi.lib")
target_include_directories(${BINARY_NAME} PRIVATE "${CMAKE_SOURCE_DIR}")

# Run the Flutter tool portions of the build. This must not be removed.
add_dependencies(${BINARY_NAME} flutter_assemble)

# === RUST BUILD INTEGRATION ===
set(RUST_SOURCE_DIR "${CMAKE_SOURCE_DIR}/../native")
get_filename_component(RUST_WORKSPACE_DIR "${RUST_SOURCE_DIR}/../../.." ABSOLUTE)
set(RUST_LIB_NAME "native")

if (CMAKE_BUILD_TYPE MATCHES "^(Debug|RelWithDebInfo)$")
    set(RUST_BUILD_FLAG "")
    set(RUST_TARGET_SUBDIR "debug")
else()
    set(RUST_BUILD_FLAG "--release")
    set(RUST_TARGET_SUBDIR "release")
endif()

set(RUST_TARGET_PATH "${RUST_WORKSPACE_DIR}/target/${RUST_TARGET_SUBDIR}/${RUST_LIB_NAME}.dll")

# Custom command to build Rust code
add_custom_command(
    OUTPUT "${RUST_TARGET_PATH}"
    COMMAND cargo build --manifest-path "${RUST_SOURCE_DIR}/Cargo.toml" --lib ${RUST_BUILD_FLAG}
    WORKING_DIRECTORY "${RUST_SOURCE_DIR}"
    COMMENT "Building Rust library ${RUST_LIB_NAME}..."
    VERBATIM
)

# Custom target to ensure the build runs
add_custom_target(rust_build ALL DEPENDS "${RUST_TARGET_PATH}")
add_dependencies(${BINARY_NAME} rust_build)

# Start: Install the Rust DLL to the output directory
install(FILES "${RUST_TARGET_PATH}" DESTINATION "${CMAKE_INSTALL_PREFIX}" COMPONENT Runtime)
# End: Install the Rust DLL to the output directory
