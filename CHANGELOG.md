## 0.2.1

* Fix pub score: WASM-safe IO imports (default stub, `dart.library.io` only).
* Migrate UI imports to `material_ui` for current Flutter static analysis.

## 0.2.0

* Cover all common Flutter image sources in one API:
  * `SmartImage.cachedNetwork` — disk cache via `CachedNetworkImage`
  * `SmartImage.file` — filesystem raster / SVG (not on web)
  * `SmartImage.memory` / `.svgMemory` — encoded bytes
  * `SmartImage.svgString` — inline SVG markup
  * `SmartImage.provider` — custom `ImageProvider`
  * `SmartImage.fadeIn` — `FadeInImage` helper
  * `smartDecorationImage(...)` — `DecorationImage` from path rules
* `SmartImageConfig.useDiskCache` and `fadeInDuration` defaults via scope.
* Path resolver: `file:` URIs and `cachedNetwork` kind.

## 0.1.0

* Initial release: `SmartImage` for asset / network / SVG with path aliases,
  `SmartImageScope` defaults, placeholders, and error UI.
* Named constructors: `SmartImage.asset`, `.network`, `.svg`.
