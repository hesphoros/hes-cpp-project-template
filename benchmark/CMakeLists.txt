# Benchmark configuration and examples

add_executable(benchmarks
    benchmark_example.cpp
)

# Find Google Benchmark
include(FetchContent)
FetchContent_Declare(
    benchmark
    GIT_REPOSITORY https://github.com/google/benchmark.git
    GIT_TAG v1.8.3
)
set(BENCHMARK_ENABLE_TESTING OFF CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(benchmark)

target_link_libraries(benchmarks PRIVATE
    ${PROJECT_NAME}_lib
    benchmark::benchmark
)

target_include_directories(benchmarks PRIVATE
    ${PROJECT_SOURCE_DIR}/include
)
