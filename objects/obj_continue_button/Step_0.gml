
/// @description Handle Continue button interaction

// Get mouse position in GUI coordinates
var _mouse_x = device_mouse_x_to_gui(0);
var _mouse_y = device_mouse_y_to_gui(0);

// Determine whether this button can receive input
var _can_interact = false;

if (instance_exists(controller))
{
    _can_interact =
        controller.screen_manager.can_receive_input(ScreenId.GAMEPLAY)
        && controller.get_campaign_phase() == CampaignPhase.REVIEWING;
}

// Update shared button interaction state
var _clicked = ui_button_update_state(
    button_ui_state,
    _can_interact,
    _mouse_x,
    _mouse_y,
    mouse_check_button(mb_left),
    mouse_check_button_pressed(mb_left)
);

// Keep the existing hover reference synchronized
is_hovered = button_ui_state.hovered;

// Request progression when clicked
if (_clicked && _can_interact)
{
    controller.request_continue();
}
