# Inter font provenance

The approved Red Hawks reference PDF embeds Inter Regular, Medium, SemiBold,
Bold, ExtraBold, and Black. These static font files come from the official
Inter 4.1 release:

- Source: `https://github.com/rsms/inter/releases/download/v4.1/Inter-4.1.zip`
- Archive SHA-256: `9883fdd4a49d4fb66bd8177ba6625ef9a64aa45899767dde3d36aa425756b11e`
- License: SIL Open Font License 1.1, preserved in `OFL.txt`

Inter does not cover Arabic. Flutter therefore uses the platform Arabic
fallback font while preserving the same hierarchy, weight, and spacing tokens.
