#if Elementor
    import Testing
    import WordPress
    import WordPress_Elementor

    @Suite
    struct `WordPress.Elementor.Style Tests` {
        @Test func `a style sheet gives its rules by element, with the part and the widths they hold for`() {
            let style = WordPress.Elementor.Style(
                """
                .elementor-kit-5{--e-global-color-a1:#AB9;--gap: 4px;}
                /* { a comment } */
                .elementor-7 .elementor-element.elementor-element-0ab:not(.x, .y), .elementor-7 .elementor-element-0ab > .layer{background-image:url("data:image/png;base64,{}");color:var( --e-global-color-a1 );}
                @import "x.css";
                @media(max-width:1024px) and (min-width:768px){.elementor-7 .elementor-element-0ab .elementor-heading-title{font-size:20px}}
                @supports(display:grid){.elementor-element-0ab{color:red}}
                .elementor-7 .elementor-element-1cd{width:50%
                """
            )
            #expect(style.variables == ["--e-global-color-a1": "#AB9", "--gap": "4px"])
            #expect(style.rules.map(\.element) == ["0ab", "0ab", "0ab", "1cd"])
            #expect(style.rules.map(\.part) == [":not(.x, .y)", "> .layer", ".elementor-heading-title", ""])
            #expect(style.rules.map(\.minimum) == [nil, nil, 768, nil])
            #expect(style.rules.map(\.maximum) == [nil, nil, 1024, nil])
            #expect(style.rules[0].declarations.map(\.name) == ["background-image", "color"])
            #expect(style.rules[0].declarations[0].value == "url(\"data:image/png;base64,{}\")")
            #expect(style.resolved("1px solid var( --e-global-color-a1 )") == "1px solid #AB9")
            #expect(style.resolved("var(--none, blue)") == "blue")
            #expect(style.resolved("var(--none, rgb(1, 2, 3)) solid") == "rgb(1, 2, 3) solid")
            #expect(style.rules[3].declarations == [WordPress.Elementor.Style.Declaration(name: "width", value: "50%")])
        }

        @Test func `the rule of a whole page is found by the page's number`() {
            let style = WordPress.Elementor.Style("body.elementor-page-12:not(.x), body.elementor-page-12 > .layer{background-color:#EEE}")
            #expect(style.rules.map(\.element) == ["page-12", "page-12"])
            #expect(style.rules.map(\.part) == [":not(.x)", "> .layer"])
        }

        @Test func `two style sheets give the rules of both in order, and the later value of a variable`() {
            let kit = WordPress.Elementor.Style(".elementor-kit-5{--gap:4px;--ink:#000}.elementor-element-0ab{color:red}")
            let post = WordPress.Elementor.Style(".elementor-kit-7{--gap:8px}.elementor-element-1cd{color:blue}")
            let both = kit + post
            #expect(both.variables == ["--gap": "8px", "--ink": "#000"])
            #expect(both.rules.map(\.element) == ["0ab", "1cd"])
        }
    }
#endif
