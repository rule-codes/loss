import Loss
import Quantity_Test_Support
import Testing

enum `Loss Tests` {}

extension `Loss Tests` {
    enum Ratio: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension() }
    }
}

extension `Loss Tests` {
    @Suite struct `Loss is a kind of quantity in one (a pure number)` {
        @Test func `Its dimension is one`() {
            #expect(Loss.dimension == Quantity.Dimension())
            #expect(Quantity.Laws.dimension(Loss.self))
        }

        @Test func `An amount given in one (a pure number) keeps its scalar`() {
            #expect(Loss.amount(2.5).underlying == 2.5)
        }

        @Test func `An amount of loss is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Loss.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Loss.Value<Double>>.stride == MemoryLayout<Double>.stride)
            #expect(MemoryLayout<Loss.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
        }

        @Test func `Amounts of loss add, scale and compare as every kind of quantity`() {
            #expect(Quantity.Laws.addition(Loss.self, 0.025, 0.5))
            #expect(Quantity.Laws.scaling(Loss.self, 0.025, by: 4.0))
            #expect(Loss.amount(0.025) < Loss.amount(0.5))
        }

        @Test func `An amount of loss never mixes with another kind of the same dimension`() {
            #expect(ObjectIdentifier(Loss.Value<Double>.self) != ObjectIdentifier(Tagged<Ratio, Double>.self))
        }
    }

    @Suite struct `Quality is the reciprocal of the loss factor` {
        @Test func `Its dimension is one`() {
            #expect(Loss.Quality.dimension == Quantity.Dimension())
            #expect(Quantity.Laws.dimension(Loss.Quality.self))
        }

        @Test func `A quality is its own kind, never added to a loss factor`() {
            #expect(ObjectIdentifier(Loss.Quality.Value<Double>.self) != ObjectIdentifier(Loss.Value<Double>.self))
            #expect(Quantity.Laws.addition(Loss.Quality.self, 40.0, 2.0))
        }

        @Test func `A loss factor's quality, and back`() {
            #expect(Loss.amount(0.025).quality == Loss.Quality.amount(40.0))
            #expect(Loss.Quality.amount(40.0).loss == Loss.amount(0.025))
        }
    }
}
