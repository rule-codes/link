extension Link {

    public enum Position: Sendable, Hashable {

        case front

        case back
    }

    @available(*, deprecated, renamed: "Position")
    public typealias End = Position
}
