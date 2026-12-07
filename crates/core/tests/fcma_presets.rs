use fcma_core::settings::{Settings, VisualPreset};

#[test]
fn appearance_presets_preserve_every_unrelated_setting_and_roundtrip() {
    for preset in VisualPreset::ALL {
        let mut settings = Settings::parse("greet_name=FCMA user\nlang=vi\nautostart=true\nclipboard_history=true\ndock_size=61\ndock_gap=13\n");
        let before = settings.serialize();
        settings.apply_visual_preset(preset);
        assert!(settings.matches_visual_preset(preset));
        let after = settings.serialize();
        let visual_keys = [
            "theme",
            "accent",
            "dock_material",
            "notch_material",
            "dock_surface",
            "dock_opacity",
            "dock_blur",
            "blur",
            "transparency",
            "dock_round",
            "notch_round",
            "icon_style",
            "menubar_style",
            "widget_style",
        ];
        for line in before.lines() {
            let key = line.split('=').next().unwrap();
            if !visual_keys.contains(&key) {
                assert!(
                    after.lines().any(|candidate| candidate == line),
                    "Changed unrelated setting: {line}"
                );
            }
        }
        assert_eq!(Settings::parse(&after), settings);
        settings.accent = 5;
        assert!(!settings.matches_visual_preset(preset));
    }
}

#[test]
fn first_launch_uses_aurora_without_enabling_sensitive_features() {
    let settings = Settings::first_launch();
    assert!(settings.matches_visual_preset(VisualPreset::Aurora));
    assert!(
        !settings.autostart
            && !settings.takeover
            && !settings.clipboard_history
            && !settings.notch_send
    );
}
