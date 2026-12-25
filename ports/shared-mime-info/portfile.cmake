set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

vcpkg_from_gitlab(
    OUT_SOURCE_PATH SOURCE_PATH
    GITLAB_URL "https://gitlab.freedesktop.org"
    REPO "xdg/shared-mime-info"
    REF "${VERSION}"
    SHA512 042b8e6e54d93b19e34624b30d2ba2808e068bf68d9138103f41f077e805e0de1cfb7a519b643adbe329818ee685506239e918bce169565a0809cf01ccc68ddf
)

set(VCPKG_BUILD_TYPE release)  # only data

file(INSTALL "${SOURCE_PATH}/data/freedesktop.org.xml.in" DESTINATION "${CURRENT_PACKAGES_DIR}/share/mime/packages" RENAME "freedesktop.org.xml")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/COPYING")

