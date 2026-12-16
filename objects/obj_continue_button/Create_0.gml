
/// @description Initialize the shared Continue button

// Reference to the main game controller
controller = noone;

// Get the Continue button's layout region
var _region = get_ui_regions().continue_button;

// Apply the shared layout dimensions
button_x = _region.x;
button_y = _region.y;
button_width = _region.width;
button_height = _region.height;

// Create shared button state
button_ui_state = ui_button_create(
    "continue",
    "CONTINUE",
    {
        x: button_x,
        y: button_y,
        width: button_width,
        height: button_height
    },
    UIButtonStyle.PRIMARY,
    true,
    undefined,
    UIButtonTextMode.CENTER
);

// Legacy hover reference
is_hovered = false;
