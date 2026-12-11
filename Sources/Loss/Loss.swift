@frozen public enum Loss {}

extension Loss: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Loss {
    public typealias Value<Scalar> = Tagged<Loss, Scalar>
}
