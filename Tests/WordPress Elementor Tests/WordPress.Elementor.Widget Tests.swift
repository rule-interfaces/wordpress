#if Elementor
    import JSON
    import Standard_Library_Extensions_Test_Support
    import Testing
    import WordPress
    import WordPress_Elementor

    @Suite(.hang)
    struct `WordPress.Elementor.Widget Tests` {
        static let page = """
            <header data-elementor-type="header"><div data-id="a" data-widget_type="heading.default"><h2>Menu</h2></div></header>
            <div data-elementor-type="wp-page"><div class="e-con">
            <div data-id="b" data-widget_type="text-editor.default"><style>.x{}</style><p>Fiets <a href="/mee?a=1&amp;b=2">mee</a> &amp; geniet<br>samen</div>
            <div data-id="c" data-settings="{&quot;youtube_url&quot;:&quot;https://example.org/v&quot;}" data-widget_type="video.default"><svg/></div>
            <div class="elementor-hidden-desktop"><div class="elementor-hidden-tablet" data-id="d" data-widget_type="archive-posts.archive_custom"><div data-elementor-type="loop" class="post-5 type-trips"><div data-id="e" data-widget_type="image.default"><img src="/foto.jpg"></div>los</div></div></div>
            <div data-id="f" data-widget_type="testimonial-carousel.default">
            <div class="elementor-testimonial"><div class="elementor-testimonial__text"> Heel   mooi. </div>
            <div class="elementor-testimonial__image"><img src="/an.jpg"></div>
            <span class="elementor-testimonial__name">An</span><span class="elementor-testimonial__title">Groepsreis | Heuvels</span></div>
            <div class="elementor-testimonial"><div class="elementor-testimonial__text">Leuk.</div><span class="elementor-testimonial__name">Bo</span></div>
            </div></div></div>
            """

        @Test func `each widget of a page is read in its order, with the document it stands in and only its own content`() {
            let widgets = WordPress.Elementor.Widget.all(in: Self.page)
            #expect(widgets.map(\.id) == ["a", "b", "c", "d", "e", "f"])
            #expect(widgets.map(\.type) == ["heading", "text-editor", "video", "archive-posts", "image", "testimonial-carousel"])
            #expect(widgets.map(\.document) == ["header", "wp-page", "wp-page", "wp-page", "loop", "wp-page"])
            #expect(widgets[1].content.text == "Fiets mee & geniet samen")
            #expect(widgets[1].content.html == "<p>Fiets <a href=\"/mee?a=1&amp;b=2\">mee</a> &amp; geniet<br>samen")
            #expect(widgets[2].settings["youtube_url"] == "https://example.org/v")
            #expect(widgets[3].content.text.isEmpty)
            #expect(widgets[3].cards == ["trips"])
            #expect(widgets.map(\.hidden) == [[], [], [], [.desktop, .tablet], [.desktop, .tablet], []])
            #expect(widgets[4].content.first("src", of: "img") == "/foto.jpg")
        }

        @Test func `a widget outside every document, without an id, has neither`() {
            let widgets = WordPress.Elementor.Widget.all(in: #"<div data-widget_type="heading.default"><h2>Menu</h2></div>"#)
            #expect(widgets.map(\.id) == [""])
            #expect(widgets.map(\.document) == [""])
            #expect(widgets.map(\.type) == ["heading"])
        }

        @Test func `a carousel gives its testimonials, a photo only where it has one`() throws {
            let carousel = try #require(WordPress.Elementor.Widget.all(in: Self.page).last)
            #expect(
                WordPress.Elementor.Testimonial.all(in: carousel) == [
                    WordPress.Elementor.Testimonial(text: "Heel mooi.", name: "An", title: "Groepsreis | Heuvels", image: "/an.jpg"),
                    WordPress.Elementor.Testimonial(text: "Leuk.", name: "Bo", title: ""),
                ]
            )
        }
    }
#endif
