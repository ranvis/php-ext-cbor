# Changelog

[Unreleased]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.12...HEAD
## [Unreleased]
### Added
### Changed
### Removed
### Fixed
### Security
### Deprecated

[0.4.12]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.11...v0.4.12
## [0.4.12] - 2026-12-08
### Added
- Support PHP 8.6.

[0.4.11]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.10...v0.4.11
## [0.4.11] - 2026-02-20
### Added
- Support PHP 8.5.
### Fixed
- Fix random crash on thread safe build.

[0.4.10]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.9...v0.4.10
## [0.4.10] - 2024-09-12
### Added
- Support PHP 8.4.
### Fixed
- Fix decoding with `'string_ref'` shares an instance of `XString` for the same string.

[0.4.9]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.8...v0.4.9
## [0.4.9] - 2023-11-14
### Changed
- Show error name in EDN error output.
### Fixed
- Fix crash when encoding unknown class instance contained in `EncodeParams`.
- Fix an error when `CBOR_EDN` decode encounters simple(0..19).
- Fix `Decoder` not freeing the last value on destruction.
- Fix memory leaks on certain conditions. When undefined or string-ref is used; when `FloatX` creation failed.
### Security
- Prohibit decoding of a shareable whose content is a sharedref referencing that shareable itself under `'shared_ref' => 'unsafe_ref'`. Such variables hang PHP when evaluated.

[0.4.8]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.7...v0.4.8
## [0.4.8] - 2023-10-28
### Added
- Add `CBOR_CDE` encode flag.
- Add `FloatX->toBinary()` method.
- Add `Float16->toFloat32()` and `Float32->toFloat16()`.
### Fixed
- Fix a few memory leaks on encoding.

[0.4.7]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.6...v0.4.7
## [0.4.7] - 2023-10-22
### Fixed
- Fix the options parameter does not allow specifying `null`.
- Fix crash on encoding `Traversable` without rewind handler.

[0.4.6]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.5...v0.4.6
## [0.4.6] - 2023-05-07
### Added
- Add `CBOR_MAP_NO_DUP_KEY` encode flag.
- Add decode option `'shared_ref'` => `'shareable_only'`.
### Fixed
- When `'shared_ref'` is active, objects (whether as a reference or in a `EncodeParams` instance) are not shared if there are multiple references to a value, but only one to the pointing object directly.
- NaN fraction bits are not preserved when cast to float internally.
- Correct the documentation of the default value for the option `'shared_ref'`. It had been `false` since alpha release.
- Correct the documentation of encoding float with flags. Informational loss is not prevented on encoding if either `CBOR_FLOAT16` or `CBOR_FLOAT32` is specified, because it forces type of PHP `float` to the specified size.

[0.4.5]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.4...v0.4.5
## [0.4.5] - 2023-03-04
### Security
- Fix crash when decoding some type with `'shared_ref'` => `'shareable'`.

[0.4.4]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.3...v0.4.4
## [0.4.4] - 2023-02-28
### Fixed
- Fix infinite loop when `array_walk()` is applied on CBOR value types.
- Fix memory leak when decoding `undefined` value.
- Fix memory leak when encoding `Traversable`.

[0.4.3]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.2...v0.4.3
## [0.4.3] - 2023-01-28
### Added
- Add `'offset'` and `'length'` options to `cbor_decode()`.
- Add `$offset` and `$length` parameters to `Cbor\Decoder->add()`.
- Add encoding of `Traversable` to `map`.
### Changed
- `'max_size'` on decode is enforced for indefinite-length elements too.
### Fixed
- Fix redundant representation of EDN string if text string has some sort of invalid UTF-8 sequences.

[0.4.2]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.1...v0.4.2
## [0.4.2] - 2022-12-10
### Added
- Add `CBOR_EDN` flag to decode to Extended Diagnostic Notation string.
### Fixed
- Stub: `'uri'` option was missing.
- Fix `CBOR_INT_KEY` overhead on encoding.

[0.4.1]: https://github.com/ranvis/php-ext-cbor/compare/v0.4.0...v0.4.1
## [0.4.1] - 2022-04-25
### Added
- Add `Decoder` class.
### Fixed
- Fix memory leak on `CBOR_ERROR_EXTRANEOUS_DATA` error.
### Security
- Fix use-after-free on `XString` member access or string cast.

[0.4.0]: https://github.com/ranvis/php-ext-cbor/compare/v0.3.2...v0.4.0
## [0.4.0] - 2022-04-20
### Added
- Add encoding of PSR-7 `UriInterface`.
### Changed
- Rename `Tag::MIME` to `Tag::MIME_MSG`.

[0.3.2]: https://github.com/ranvis/php-ext-cbor/compare/v0.3.1...v0.3.2
## [0.3.2] - 2022-04-19
### Added
- Add `CBOR_MAP_NO_DUP_KEY` decode flag.
- Add stub for IDE.
- Add more detailed exception message.
### Fixed
- Remove redundant zval deref.

[0.3.1]: https://github.com/ranvis/php-ext-cbor/compare/v0.3.0...v0.3.1
## [0.3.1] - 2022-04-13
### Fixed
- Fix `CBOR_FLOAT*` flags check on decoding.

[0.3.0]: https://github.com/ranvis/php-ext-cbor/commits/v0.3.0
## [0.3.0] - 2022-04-11
### Added
- Add encoding of `\DateTimeInterface`, `\GMP`, `\Decimal`.
- Add interface `Serializable`.
- Add `EncodeParams` class.
- Add custom processing of half-precision float.
- Imlement encode to compact float mode by specifying both `PHP_CBOR_FLOAT16` and `PHP_CBOR_FLOAT32`.
- Add some constants for tags defined in spec.
- Encode integer `string` key as CBOR `integer` with `CBOR_INT_KEY`.
- Decode of `integer` keys of negative or outside PHP `int` range.
- Add type handlers and custom serialization for CBOR types.
- Implement `\JsonSerializable` for CBOR types.
- Implement low-level encoder/decoder.
- Implement reserved simple value.
### Changed
- Use custom property handler for `FloatX` to avoid unnecessary value translation.
- Renumber flags.
### Fixed
- Fix error code of shareable.
- Fix `XString` possible interned string.
- Add `FloatX` restoration error handling.
- Fix error message generation.
- Remove numeric key check for object.
- Clean up allocations.

## 0.2.2a2 - 2022-03-16
### Fixed
- Fix crash on encoding `Shareable` with `'shared_ref'` off.

## 0.2.2a1 - 2022-03-15
### Added
- Add `'shared_ref'` encode/decode option.
- Add `'shared_ref'` => `'unsafe_ref'` option value.
### Changed
- Disable reference value sharing by default.
### Fixed
- Fix crash on some sort of decode error.
- Validate decoded map key for property.
- Fix error code of undecodable shareable content.

## 0.2.1a1 - 2022-03-12
### Added
- Add `'string_ref'` encode option.
### Changed
- Rename namespace tag to `CBOR_TAG_STRING_REF_NS` from `CBOR_TAG_STRING_REF_NAMESPACE`.
- Rename `Tag->data` to `Tag->content`.

## 0.2.0a2 - 2022-03-11
### Added
- Implement `FloatX` cast to `float`.
- Add `'string_ref'` decode option.
### Fixed
- Fix error code of broken map.
- Fix depth calculation.
### Security
- Limit preallocation size of array.

## 0.2.0a1 - 2022-03-10
### Added
- Add `PHP_CBOR_MAP_AS_ARRAY` decode flag to decode CBOR `map` into PHP `array`.
### Changed
- Replace depth argument with `'max_depth'` option array item.
### Fixed
- Fix error code when allowed depth is too large.
### Security
- Add sanity check for array and map decode.

## 0.1.0a1 - 2022-03-07
### Added
- Basic encode and decode functionality is implemented.
