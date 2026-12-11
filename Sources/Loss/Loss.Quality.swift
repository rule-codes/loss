extension Loss {
    @frozen public enum Quality {}
}

extension Loss.Quality: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Loss.Quality {
    public typealias Value<Scalar> = Tagged<Loss.Quality, Scalar>
}
