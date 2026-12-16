
/// @description Draw the shared Continue button

// Only draw when the controller exists
if (!instance_exists(controller))
{
    exit;
}

// Only show Continue during the result-review phase
if (controller.get_campaign_phase() != CampaignPhase.REVIEWING)
{
    exit;
}

// Synchronize button properties
ui_button_set_bounds(
    button_ui_state,
    {
        x: button_x,
        y: button_y,
        width: button_width,
        height: button_height
    }
);

button_ui_state.label = "CONTINUE";
button_ui_state.style = UIButtonStyle.PRIMARY;
button_ui_state.enabled = true;
button_ui_state.visible = true;
button_ui_state.hovered = is_hovered;

// Draw through the shared renderer
draw_ui_button(button_ui_state);
