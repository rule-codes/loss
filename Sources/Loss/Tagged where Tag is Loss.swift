public import Quantity

extension Tagged::Tagged where Tag == Loss, Underlying: FloatingPoint {
    @inlinable
    public var quality: Loss.Quality.Value<Underlying> { Loss.Quality.amount(1 / underlying) }
}
