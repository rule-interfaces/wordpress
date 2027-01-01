import JSON
import Standard_Library_Extensions_Test_Support
import Testing
import WordPress

@Suite(.hang)
struct `WordPress.Media Tests` {
    @Test func `an upload is read with its sizes, and a file that is no image without them`() throws {
        let image = try JSON.parse(
            #"""
            {"id":5,"source_url":"https://example.org/a.jpg","mime_type":"image/jpeg","title":{"rendered":"A"},"caption":{"rendered":""},"alt_text":"Col",
            "media_details":{"width":2048,"height":1536,"file":"a.jpg","sizes":{"medium":{"file":"b.jpg","width":300,"height":225,"mime_type":"image/jpeg","source_url":"https://example.org/b.jpg"}}}}
            """#
        )
        let file = try JSON.parse(
            #"{"id":6,"source_url":"https://example.org/a.pdf","mime_type":"application/pdf","title":{"rendered":"A"},"caption":{"rendered":""},"alt_text":"","media_details":{"filesize":3}}"#
        )
        let read = try WordPress.Media(json: image)
        #expect(read.details.width == 2048)
        #expect(read.details.sizes?["medium"]?.width == 300)
        #expect(read.details.sizes?["medium"]?.source.uri.value == "https://example.org/b.jpg")
        #expect(try WordPress.Media(json: file).details == WordPress.Media.Details())
    }

    @Test func `a drawing gives the lengths of its sizes as text or none, and its address in any script`() throws {
        let json = try JSON.parse(#"{"width":"150","height":false,"source_url":"https://example.org/van–zee.svg"}"#)
        let size = try WordPress.Media.Size(json: json)
        #expect(size.width == 150)
        #expect(size.height == nil)
        #expect(size.source.uri.value == "https://example.org/van%E2%80%93zee.svg")
        #expect(try WordPress.Media.Size(json: size.json) == size)
    }

    @Test func `a term is read with its parent, and one of a flat taxonomy without`() throws {
        let region = try JSON.parse(
            #"{"id":101,"count":1,"description":"","link":"https://example.org/bestemming/alpen/","name":"Alpen","slug":"alpen","taxonomy":"travel_locations","parent":98,"meta":[]}"#
        )
        let tag = try JSON.parse(
            #"{"id":94,"count":1,"description":"","link":"https://example.org/tag/alpen/","name":"alpen","slug":"alpen","taxonomy":"post_tag","meta":[]}"#
        )
        #expect(try WordPress.Term(json: region).parent == 98)
        #expect(try WordPress.Term(json: tag).parent == nil)
    }
}
