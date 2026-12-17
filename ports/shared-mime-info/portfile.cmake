set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

vcpkg_from_gitlab(
    OUT_SOURCE_PATH SOURCE_PATH
    GITLAB_URL "https://gitlab.freedesktop.org"
    REPO "xdg/shared-mime-info"
    REF "${VERSION}"
    SHA512 203fe6625d3e6b5236a86788bddcf11147815b483c713b1b3efeea15d5d55a77ddb88074e46377c6dd1e7bb2d5c0c0f9b34adf6f057398ef872bad0d421360c2
)

set(VCPKG_BUILD_TYPE release)  # only data

file(INSTALL "${SOURCE_PATH}/data/freedesktop.org.xml.in" DESTINATION "${CURRENT_PACKAGES_DIR}/share/mime/packages" RENAME "freedesktop.org.xml")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/COPYING")

