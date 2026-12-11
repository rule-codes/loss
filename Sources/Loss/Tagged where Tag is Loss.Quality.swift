public import Quantity

extension Tagged::Tagged where Tag == Loss.Quality, Underlying: FloatingPoint {
    @inlinable
    public var loss: Loss.Value<Underlying> { Loss.amount(1 / underlying) }
}
