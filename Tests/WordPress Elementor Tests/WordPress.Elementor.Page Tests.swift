#if Elementor
    import Testing
    import WordPress
    import WordPress_Elementor

    @Suite
    struct `WordPress.Elementor.Page Tests` {
        @Test func `a page keeps its containers, and each widget the container it stands in`() {
            let page = WordPress.Elementor.Page(
                """
                <div data-elementor-type="wp-page">
                <div class="e-con-boxed" data-id="a" data-element_type="container"><div class="e-con-inner">
                <div data-id="b" data-element_type="widget" data-widget_type="heading.default" id="top"><h2>Fiets</h2></div>
                <div class="e-con-full elementor-hidden-mobile" data-id="c" data-element_type="container">
                <div class="elementor-align-center" data-id="d" data-element_type="widget" data-widget_type="icon.default">
                <svg class="e-font-icon-svg e-fas-globe" viewBox="0 0 496 512"><path d="M1 2z"/><path d="M3 4z"/></svg><svg viewBox="0 0 1 1"><path d="M5 6z"></path></svg></div>
                </div></div></div>
                <div data-id="e" data-element_type="container"></div>
                <div data-id="f" data-widget_type="heading.default"><h2>Los</h2></div>
                </div>
                """
            )
            #expect(page.containers.map(\.id) == ["a", "c", "e"])
            #expect(page.containers.map(\.parent) == [nil, 0, nil])
            #expect(page.containers.map(\.place) == [0, 1, 2])
            #expect(page.containers.map(\.boxed) == [true, false, false])
            #expect(page.containers.map(\.hidden) == [[], [.mobile], []])
            #expect(page.widgets.map(\.container) == [0, 1, nil])
            #expect(page.widgets.map(\.anchor) == ["top", nil, nil])
            #expect(page.widgets[1].names == ["elementor-align-center"])
            #expect(page.widgets[1].icon == WordPress.Elementor.Icon(name: "fas-globe", box: "0 0 496 512", outline: "M1 2z"))
            #expect(page.widgets[2].content.text == "Los")
        }
    }
#endif
