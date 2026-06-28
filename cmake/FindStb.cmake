# FindStb.cmake - Locate the stb headers
# This module defines:
#   Stb_FOUND          - True if stb headers found
#   Stb_INCLUDE_DIRS   - The directory containing stb headers
#   Stb::Stb           - Imported target for stb (header‑only)

find_path(Stb_INCLUDE_DIR
        NAMES stb_image.h      # you can add more headers if needed
        PATHS
        ${STB_ROOT}
        ${CMAKE_INCLUDE_PATH}
        /usr/local/include
        /usr/include
        PATH_SUFFIXES stb
)

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(Stb
        REQUIRED_VARS Stb_INCLUDE_DIR
)

if(Stb_FOUND AND NOT TARGET Stb::Stb)
    add_library(Stb::Stb INTERFACE IMPORTED)
    set_target_properties(Stb::Stb PROPERTIES
            INTERFACE_INCLUDE_DIRECTORIES "${Stb_INCLUDE_DIR}"
    )
endif()

mark_as_advanced(Stb_INCLUDE_DIR)
