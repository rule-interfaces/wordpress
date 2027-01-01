import JSON
import Standard_Library_Extensions_Test_Support
import Testing
import WordPress

extension WordPress.Localized {
    @Suite
    struct Test {
        @Suite(.hang)
        struct Unit {}
    }
}

extension WordPress.Localized.Test.Unit {
    @Test func `the object a script localizes is read with its name`() throws {
        let script = """

            var example_data = {"label":"a; b = c","dates":[{"start_date":"2027-04-30"}]};
            //# sourceURL=example-js-extra

            """
        let localized = WordPress.Localized.all(in: script)
        #expect(localized.map(\.name) == ["example_data"])
        #expect(localized.first?.value == (try JSON.parse(#"{"label":"a; b = c","dates":[{"start_date":"2027-04-30"}]}"#)))
    }

    @Test func `each localized line is read, and lines that are not are passed over`() {
        let script = """
            var first = {"a":1};
            var second = [1,2];
            window.other = {"b":2};
            var broken = {"c":;
            """
        #expect(WordPress.Localized.all(in: script).map(\.name) == ["first", "second"])
    }

    @Test func `a localized name is a script identifier, and a line with another name is passed over`() {
        let script = """
            var $example_1 = 1;
            var a.b = 2;
            """
        #expect(WordPress.Localized.all(in: script).map(\.name) == ["$example_1"])
    }
}
