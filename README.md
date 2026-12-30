# wordpress

Use this package when a program reads the entries of a WordPress site through the REST API that every WordPress site serves, and you want the call as one typed value.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/wordpress", branch: "main")`
- `.product(name: "WordPress", package: "wordpress")`
- `.product(name: "WordPress HTTP Client", package: "wordpress")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "WordPress Elementor", package: "wordpress")`, which needs `traits: ["Elementor"]` on the `.package` line
- `.product(name: "WordPress Test Support", package: "wordpress")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `WordPress` (library)
- `WordPress HTTP Client` (library)
- `WordPress Elementor` (library)
- `WordPress Test Support` (library)

## Traits

- `HTTPClient`
- `Elementor`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### WordPress

- `WordPress` (enum)
- `WordPress.API` (struct)
- `WordPress.API.Interface` (protocol)
- `WordPress.Address` (struct)
- `WordPress.Category` (struct)
- `WordPress.Entry` (struct)
- `WordPress.Entry.Embedded` (struct)
- `WordPress.Entry.Embedded.Media` (struct)
- `WordPress.Entry.Embedded.Term` (struct)
- `WordPress.Entry.Kind` (struct)
- `WordPress.Entry.List` (struct)
- `WordPress.Entry.List.Reply` (struct)
- `WordPress.Entry.List.Reply.Body` (typealias)
- `WordPress.Entry.List.Reply.Buffer` (typealias)
- `WordPress.Entry.List.Reply.Failure` (typealias)
- `WordPress.Entry.List.Reply.Input` (typealias)
- `WordPress.Entry.List.Reply.Output` (typealias)
- `WordPress.Entry.Page` (struct)
- `WordPress.Entry.Page.Number` (struct)
- `WordPress.Entry.Page.Part` (struct)
- `WordPress.Entry.Page.Part.Buffer` (typealias)
- `WordPress.Entry.Page.Part.Failure` (typealias)
- `WordPress.Entry.Page.Part.Input` (typealias)
- `WordPress.Entry.Page.Part.Output` (typealias)
- `WordPress.Entry.Page.Size` (struct)
- `WordPress.Failure` (enum)
- `WordPress.Failure.Refusal` (struct)
- `WordPress.Failure.Refusal.Body` (typealias)
- `WordPress.Failure.Refusal.Buffer` (typealias)
- `WordPress.Failure.Refusal.Failure` (typealias)
- `WordPress.Failure.Refusal.Input` (typealias)
- `WordPress.Failure.Refusal.Output` (typealias)
- `WordPress.Image` (struct)
- `WordPress.Localized` (struct)
- `WordPress.Media` (struct)
- `WordPress.Media.Details` (struct)
- `WordPress.Media.Size` (struct)
- `WordPress.Rendered` (struct)
- `WordPress.Term` (struct)

### WordPress_Elementor

- `WordPress.Elementor` (enum)
- `WordPress.Elementor.Container` (struct)
- `WordPress.Elementor.Fragment` (struct)
- `WordPress.Elementor.Icon` (struct)
- `WordPress.Elementor.Page` (struct)
- `WordPress.Elementor.Screen` (enum)
- `WordPress.Elementor.Style` (struct)
- `WordPress.Elementor.Style.Declaration` (struct)
- `WordPress.Elementor.Style.Rule` (struct)
- `WordPress.Elementor.Testimonial` (struct)
- `WordPress.Elementor.Widget` (struct)

### WordPress_Test_Support

- `WordPress.API.Laws` (enum)

## Operations

### `WordPress.API`

- `entries(_:)`: `GET`, route not read

## Laws

- `WordPress.API.Laws.answers(_:as:)`
- `WordPress.API.Laws.reads(_:)`
