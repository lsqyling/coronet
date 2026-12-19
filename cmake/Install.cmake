# ============================================================
# Install rules
# ============================================================

include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

set(CORONET_CMAKE_INSTALL_DIR "${CMAKE_INSTALL_LIBDIR}/cmake/coronet")

install(TARGETS coronet
    EXPORT coronet_targets
    ARCHIVE  DESTINATION ${CMAKE_INSTALL_LIBDIR}
    LIBRARY  DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME  DESTINATION ${CMAKE_INSTALL_BINDIR})

install(DIRECTORY include/coronet
    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
    FILES_MATCHING PATTERN "*.hpp")

install(EXPORT coronet_targets
    FILE coronet_targets.cmake
    NAMESPACE coronet::
    DESTINATION "${CORONET_CMAKE_INSTALL_DIR}")

configure_package_config_file(
    "${PROJECT_SOURCE_DIR}/cmake/templates/Config.cmake.in"
    "${PROJECT_BINARY_DIR}/coronetConfig.cmake"
    INSTALL_DESTINATION "${CORONET_CMAKE_INSTALL_DIR}")

write_basic_package_version_file(
    "${PROJECT_BINARY_DIR}/coronetConfigVersion.cmake"
    VERSION "${PROJECT_VERSION}"
    COMPATIBILITY SameMajorVersion)

install(FILES
    "${PROJECT_BINARY_DIR}/coronetConfig.cmake"
    "${PROJECT_BINARY_DIR}/coronetConfigVersion.cmake"
    DESTINATION "${CORONET_CMAKE_INSTALL_DIR}")
