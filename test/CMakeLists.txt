# Test configuration

# Find or fetch Google Test
include(FetchContent)
FetchContent_Declare(
    googletest
    GIT_REPOSITORY https://github.com/google/googletest.git
    GIT_TAG v1.14.0
)

# For Windows: Prevent overriding the parent project's compiler/linker settings
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)

# Include Google Test
include(GoogleTest)

# Test executable
add_executable(unit_tests
    test_example.cpp
)

target_link_libraries(unit_tests PRIVATE
    ${PROJECT_NAME}_lib
    GTest::gtest_main
)

target_include_directories(unit_tests PRIVATE
    ${PROJECT_SOURCE_DIR}/include
)

# Discover tests
gtest_discover_tests(unit_tests)
