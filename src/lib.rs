#[cfg(target_family = "wasm")]
use wasm_bindgen::prelude::*;

slint::include_modules!();

#[allow(dead_code)]
#[cfg_attr(target_family = "wasm", wasm_bindgen(start))]
fn main() {
    let ui = AppWindow::new().unwrap();

    ui.invoke_switch_theme_to_light();

    let app_logic = ui.global::<AppLogic>();

    app_logic.on_is_wasm(|| {
        return true;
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
            // A slow drift, pulses of beats and a light flutter: irregular enough to look like a signal.
            let pulse = (elapsed * 6.9).sin().max(0.0);
            let target = 0.35
                + 0.18 * (elapsed * 1.1).sin()
                + 0.38 * pulse * pulse
                + 0.05 * (elapsed * 43.0).sin();
            // Move towards the target instead of jumping to it, like the ballistics of a real meter.
            level += (target.clamp(0.02, 1.0) - level) * 0.35;
            ui.global::<AppLogic>().set_volume_level(level * 100.0);
        },
    );
    timer
}
