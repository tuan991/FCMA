/// Use Windows' native Show Desktop toggle so this stays in sync with Win+D,
/// taskbar actions, and other applications.
pub fn toggle() {
    fcma_platform::keys::chord(&[fcma_platform::keys::WIN, 0x44]);
}
