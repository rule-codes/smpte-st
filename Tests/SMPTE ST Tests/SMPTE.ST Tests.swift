import SMPTE_ST
import Testing

@Suite
struct `SMPTE.ST Tests` {
    @Test
    func `the family's namespace is named by its document type`() {
        #expect("\(SMPTE.ST.self)" == "ST")
    }
}
