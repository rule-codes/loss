#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Loss
    import Testing

    extension Allocations {
        @Test
        func `Tagged loss`() {
            let quality = Loss.Quality.amount(4.0)
            Self.record("Tagged::Tagged.loss", expected: 0) { Benchmark.consume(quality.loss) }
        }

        @Test
        func `Tagged quality`() {
            let loss = Loss.amount(0.25)
            Self.record("Tagged::Tagged.quality", expected: 0) { Benchmark.consume(loss.quality) }
        }
    }
#endif
