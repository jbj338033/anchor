import Testing
@testable import DesignSystemInterface

@Test func colorsExist() {
    // Compile-time verification that tokens exist
    _ = AnchorColors.primary
    _ = AnchorColors.background
    _ = AnchorColors.text
    _ = AnchorColors.secondaryText
}

@Test func typographyExists() {
    _ = AnchorTypography.title
    _ = AnchorTypography.body
    _ = AnchorTypography.caption
}

@Test func spacingExists() {
    _ = AnchorSpacing.xs
    _ = AnchorSpacing.sm
    _ = AnchorSpacing.md
    _ = AnchorSpacing.lg
    _ = AnchorSpacing.xl
}
