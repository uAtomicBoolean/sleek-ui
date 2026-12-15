// Prevent console window in addition to Slint window in Windows release builds when, e.g., starting the app via file manager. Ignored on other platforms.
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

slint::include_modules!();

#[allow(dead_code)]
fn main() {
    let ui = AppWindow::new().unwrap();

    let app_logic = ui.global::<AppLogic>();

    // Update AppLogic's scale factor as it doesn't know it by itself.
    app_logic.set_scale_factor(ui.window().scale_factor() * 100.0);

    let ui_weak = ui.as_weak();
    app_logic.on_update_scale_factor(move |sf| {
        let ui = ui_weak.upgrade().unwrap();
        ui.window()
            .dispatch_event(slint::platform::WindowEvent::ScaleFactorChanged {
                scale_factor: sf / 100.0,
            });
    });

    app_logic.on_is_wasm(|| {
        return false;
    });

    let _volume_level_timer = start_volume_level_timer(&ui);

    ui.run().unwrap();
}

fn start_volume_level_timer(ui: &AppWindow) -> slint::Timer {
    let ui_weak = ui.as_weak();
    let mut elapsed = 0.0f32;
    let mut level = 0.0f32;
    let timer = slint::Timer::default();
    timer.start(
        slint::TimerMode::Repeated,
        std::time::Duration::from_millis(16),
        move || {
            let Some(ui) = ui_weak.upgrade() else {
                return;
            };
            elapsed += 0.016;
            let pulse = (elapsed * 6.9).sin().max(0.0);
            let target = 0.35
                + 0.18 * (elapsed * 1.1).sin()
                + 0.38 * pulse * pulse
                + 0.05 * (elapsed * 43.0).sin();
            level += (target.clamp(0.02, 1.0) - level) * 0.35;
            ui.global::<AppLogic>().set_volume_level(level * 100.0);
        },
    );
    timer
}
