# This file is included by DuckDB's build system. It specifies which extension to load

# Extension from this repo
duckdb_extension_load(unity_catalog
    SOURCE_DIR ${CMAKE_CURRENT_LIST_DIR}
    LOAD_TESTS
)

# NOTE: replace with SOURCE_DIR ${CMAKE_CURRENT_LIST_DIR}/../delta for local dev
duckdb_extension_load(delta
    GIT_URL https://github.com/duckdb/duckdb-delta
    GIT_TAG 59af49c03c0f4a24ec31b7f1240e821dab2a7208 # duckdb-delta v2.0-cyanoptera (duckdb-delta#442), the pin duckdb v2.0-cyanoptera builds
    SUBMODULES extension-ci-tools
)
