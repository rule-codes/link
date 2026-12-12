#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Link
    import Testing

    extension Allocations {
        // SAFETY: set once at first use and never mutated.
        nonisolated(unsafe) static let linkSentinel = Index<Int>(_unchecked: Ordinal(UInt(8)))
        // SAFETY: set once at first use and never mutated.
        nonisolated(unsafe) static let linkIndex = Index<Int>(_unchecked: Ordinal(UInt(1)))

        static func linkHeader() -> Link<2>.Header<Int> {
            Link<2>.Header<Int>(sentinel: Self.linkSentinel)
        }

        @Test
        func `Link.Header.init(sentinel:) makes no allocation`() {
            Self.record("Link.Header.init(sentinel:)", expected: 0) {
                Benchmark.consume(Link<2>.Header<Int>(sentinel: Self.linkSentinel))
            }
        }

        @Test
        func `Link.append(_:header:getLink:setLink:) makes no allocation`() {
            Self.record("Link.append(_:header:getLink:setLink:)", expected: 0) {
                var header = Self.linkHeader()
                Link<2>.append(Self.linkIndex, header: &header, getLink: { _, _ in Self.linkSentinel }, setLink: { _, _, _ in })
                Benchmark.consume(header)
            }
        }

        @Test
        func `Link.prepend(_:header:getLink:setLink:) makes no allocation`() {
            Self.record("Link.prepend(_:header:getLink:setLink:)", expected: 0) {
                var header = Self.linkHeader()
                Link<2>.prepend(Self.linkIndex, header: &header, getLink: { _, _ in Self.linkSentinel }, setLink: { _, _, _ in })
                Benchmark.consume(header)
            }
        }

        @Test
        func `Link.insert(_:after:header:getLink:setLink:) makes no allocation`() {
            Self.record("Link.insert(_:after:header:getLink:setLink:)", expected: 0) {
                var header = Self.linkHeader()
                Link<2>.insert(
                    Self.linkIndex,
                    after: Self.linkSentinel,
                    header: &header,
                    getLink: { _, _ in Self.linkSentinel },
                    setLink: { _, _, _ in }
                )
                Benchmark.consume(header)
            }
        }

        @Test
        func `Link.unlink(_:header:getLink:setLink:) makes no allocation`() {
            Self.record("Link.unlink(_:header:getLink:setLink:)", expected: 0) {
                var header = Self.linkHeader()
                Link<2>.unlink(Self.linkIndex, header: &header, getLink: { _, _ in Self.linkSentinel }, setLink: { _, _, _ in })
                Benchmark.consume(header)
            }
        }

        @Test
        func `Link.unlink(from:header:getLink:setLink:) makes no allocation`() {
            Self.record("Link.unlink(from:header:getLink:setLink:)", expected: 0) {
                var header = Self.linkHeader()
                header.head = Self.linkIndex
                header.tail = Self.linkIndex
                let index = Link<2>.unlink(from: .front, header: &header, getLink: { _, _ in Self.linkSentinel }, setLink: { _, _, _ in })
                Benchmark.consume(index)
            }
        }

        @Test
        func `Link.forEach(header:getLink:body:) makes no allocation`() {
            Self.record("Link.forEach(header:getLink:body:)", expected: 0) {
                var header = Self.linkHeader()
                header.head = Self.linkIndex
                Link<2>.forEach(header: header, getLink: { _, _ in Self.linkSentinel }, body: { Benchmark.consume($0) })
            }
        }
    }
#endif
