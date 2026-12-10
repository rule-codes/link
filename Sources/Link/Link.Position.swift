extension Link {

    public typealias Position = __LinkPosition
}

@frozen
public enum __LinkPosition: Sendable, Hashable {

    case front

    case back
}
