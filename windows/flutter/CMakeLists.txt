# This file controls Flutter-level build steps. It should not be edited.
cmake_minimum_required(VERSION 3.14)

# === Directories ===
set(EPHEMERAL_DIR "${CMAKE_CURRENT_SOURCE_DIR}/ephemeral")
set(WRAPPER_ROOT "${EPHEMERAL_DIR}/cpp_client_wrapper")

# === Flutter Generated Configs ===
include(${EPHEMERAL_DIR}/generated_config.cmake)
include(${EPHEMERAL_DIR}/generated_plugins.cmake)

# Set fallback for older Flutter tools
if (NOT DEFINED FLUTTER_TARGET_PLATFORM)
  set(FLUTTER_TARGET_PLATFORM "windows-x64")
endif()

# === Flutter Library Paths ===
set(FLUTTER_LIBRARY "${EPHEMERAL_DIR}/flutter_windows.dll")

# Export to parent scope
set(FLUTTER_LIBRARY          ${FLUTTER_LIBRARY}                           PARENT_SCOPE)
set(FLUTTER_ICU_DATA_FILE    "${EPHEMERAL_DIR}/icudtl.dat"                PARENT_SCOPE)
set(PROJECT_BUILD_DIR        "${PROJECT_DIR}/build/"                      PARENT_SCOPE)
set(AOT_LIBRARY              "${PROJECT_DIR}/build/windows/app.so"        PARENT_SCOPE)

# === Flutter Library Headers ===
list(APPEND FLUTTER_LIBRARY_HEADERS
  "flutter_export.h"
  "flutter_windows.h"
  "flutter_messenger.h"
  "flutter_plugin_registrar.h"
  "flutter_texture_registrar.h"
)
list(TRANSFORM FLUTTER_LIBRARY_HEADERS PREPEND "${EPHEMERAL_DIR}/")

# === Flutter Interface Library ===
add_library(flutter INTERFACE)
target_include_directories(flutter INTERFACE "${EPHEMERAL_DIR}")
target_link_libraries(flutter INTERFACE "${FLUTTER_LIBRARY}.lib")
add_dependencies(flutter flutter_assemble)

# === CPP Wrapper Source Groups ===

# Core sources
list(APPEND CPP_WRAPPER_SOURCES_CORE
  "core_implementations.cc"
  "standard_codec.cc"
)
list(TRANSFORM CPP_WRAPPER_SOURCES_CORE PREPEND "${WRAPPER_ROOT}/")

# Plugin sources
list(APPEND CPP_WRAPPER_SOURCES_PLUGIN
  "plugin_registrar.cc"
)
list(TRANSFORM CPP_WRAPPER_SOURCES_PLUGIN PREPEND "${WRAPPER_ROOT}/")

# App-level wrapper sources
list(APPEND CPP_WRAPPER_SOURCES_APP
  "flutter_engine.cc"
  "flutter_view_controller.cc"
)
list(TRANSFORM CPP_WRAPPER_SOURCES_APP PREPEND "${WRAPPER_ROOT}/")

# === Wrapper Plugin Library ===
add_library(flutter_wrapper_plugin STATIC
  ${CPP_WRAPPER_SOURCES_CORE}
  ${CPP_WRAPPER_SOURCES_PLUGIN}
)

apply_standard_settings(flutter_wrapper_plugin)

set_target_properties(flutter_wrapper_plugin PROPERTIES
  POSITION_INDEPENDENT_CODE ON
  CXX_VISIBILITY_PRESET hidden
)

target_include_directories(flutter_wrapper_plugin PUBLIC "${WRAPPER_ROOT}/include")
target_link_libraries(flutter_wrapper_plugin PUBLIC flutter)
add_dependencies(flutter_wrapper_plugin flutter_assemble)

# === Wrapper App Library ===
add_library(flutter_wrapper_app STATIC
  ${CPP_WRAPPER_SOURCES_CORE}
  ${CPP_WRAPPER_SOURCES_APP}
)

apply_standard_settings(flutter_wrapper_app)

target_include_directories(flutter_wrapper_app PUBLIC "${WRAPPER_ROOT}/include")
target_link_libraries(flutter_wrapper_app PUBLIC flutter)
add_dependencies(flutter_wrapper_app flutter_assemble)

# === Flutter Tool Backend ===
# Phony output ensures rebuild every time
set(PHONY_OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/_phony_")
set_source_files_properties("${PHONY_OUTPUT}" PROPERTIES SYMBOLIC TRUE)

add_custom_command(
  OUTPUT
    ${FLUTTER_LIBRARY}
    ${FLUTTER_LIBRARY_HEADERS}
    ${CPP_WRAPPER_SOURCES_CORE}
    ${CPP_WRAPPER_SOURCES_PLUGIN}
    ${CPP_WRAPPER_SOURCES_APP}
    ${PHONY_OUTPUT}

  COMMAND ${CMAKE_COMMAND} -E env
    ${FLUTTER_TOOL_ENVIRONMENT}
    "${FLUTTER_ROOT}/packages/flutter_tools/bin/tool_backend.bat"
      ${FLUTTER_TARGET_PLATFORM} $<CONFIG>

  VERBATIM
)

add_custom_target(flutter_assemble DEPENDS
  "${FLUTTER_LIBRARY}"
  ${FLUTTER_LIBRARY_HEADERS}
  ${CPP_WRAPPER_SOURCES_CORE}
  ${CPP_WRAPPER_SOURCES_PLUGIN}
  ${CPP_WRAPPER_SOURCES_APP}
)
add_dependencies