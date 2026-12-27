set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

vcpkg_from_git(
    OUT_SOURCE_PATH SOURCE_PATH
    URL "https://gitlab.freedesktop.org/xdg/shared-mime-info.git"
    REF fd8ab89c20093f1bfba8fa9e302ba584fffd0fd7
)

set(VCPKG_BUILD_TYPE release)  # only data

file(INSTALL "${SOURCE_PATH}/data/freedesktop.org.xml.in" DESTINATION "${CURRENT_PACKAGES_DIR}/share/mime/packages" RENAME "freedesktop.org.xml")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/COPYING")

