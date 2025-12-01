#include <benchmark/benchmark.h>

#include "example.h"

static void BM_Add(benchmark::State& state) {
    Example example;
    for (auto _ : state) {
        benchmark::DoNotOptimize(example.add(1, 2));
    }
}
BENCHMARK(BM_Add);

static void BM_AddRange(benchmark::State& state) {
    Example example;
    int a = state.range(0);
    int b = state.range(1);
    for (auto _ : state) {
        benchmark::DoNotOptimize(example.add(a, b));
    }
}
BENCHMARK(BM_AddRange)->Args({1, 2})->Args({100, 200})->Args({1000, 2000});

BENCHMARK_MAIN();
