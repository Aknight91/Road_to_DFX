
/// @description Handle shared button interaction and choice scrolling


// --------------------------------------------------
// RESET HOVER STATE
// --------------------------------------------------

is_hovered = false;


// --------------------------------------------------
// VALIDATE CONTROLLER
// --------------------------------------------------

if (!instance_exists(controller))
{
    exit;
}


// --------------------------------------------------
// VALIDATE SCREEN INPUT
// --------------------------------------------------

var _input_allowed =
    controller.screen_manager.can_receive_input(
        ScreenId.GAMEPLAY
    );

if (!_input_allowed)
{
    ui_button_update_state(
        button_ui_state,
        false,
        0,
        0,
        false,
        false
    );

    exit;
}


// --------------------------------------------------
// VALIDATE CAMPAIGN PHASE
// --------------------------------------------------

if (controller.get_campaign_phase()
    != CampaignPhase.CHOOSING)
{
    ui_button_update_state(
        button_ui_state,
        false,
        0,
        0,
        false,
        false
    );

    exit;
}


// --------------------------------------------------
// VALIDATE CHOICE INDEX
// --------------------------------------------------

if (choice_index < 0)
{
    exit;
}


// --------------------------------------------------
// GET CURRENT EVENT
// --------------------------------------------------

var _event = controller.get_current_campaign_event();

if (!is_struct(_event))
{
    exit;
}


// --------------------------------------------------
// UPDATE CHOICE SCROLLING
// --------------------------------------------------

// Only one choice button processes mouse-wheel input.
if (choice_index == 0)
{
    gameplay_choice_scroll_update(_event);
}


// --------------------------------------------------
// CALCULATE VISIBLE BUTTON POSITION
// --------------------------------------------------

var _region = get_ui_regions(_event).choices;

var _scroll = gameplay_choice_scroll_state(_event).offset;

var _visible_y = button_y - _scroll;


// --------------------------------------------------
// GET MOUSE POSITION
// --------------------------------------------------

var _mouse_x = device_mouse_x_to_gui(0);
var _mouse_y = device_mouse_y_to_gui(0);


// --------------------------------------------------
// VALIDATE VIEWPORT
// --------------------------------------------------

var _inside_viewport = point_in_rectangle(
    _mouse_x,
    _mouse_y,
    _region.x,
    _region.y,
    _region.x + _region.width,
    _region.y + _region.height
);


// --------------------------------------------------
// SYNCHRONIZE SHARED BUTTON DEFINITION
// --------------------------------------------------

ui_button_set_bounds(
    button_ui_state,
    {
        x: button_x,
        y: _visible_y,
        width: button_width,
        height: button_height
    }
);

button_ui_state.label = choice_label;
button_ui_state.style = button_style;
button_ui_state.enabled = true;
button_ui_state.visible = true;


// --------------------------------------------------
// PROCESS SHARED BUTTON INTERACTION
// --------------------------------------------------

var _clicked = ui_button_update_state(
    button_ui_state,
    _inside_viewport,
    _mouse_x,
    _mouse_y,
    mouse_check_button(mb_left),
    mouse_check_button_pressed(mb_left)
);


// Maintain compatibility with existing button state.
is_hovered = button_ui_state.hovered;


// --------------------------------------------------
// PROCESS GAMEPLAY ACTION
// --------------------------------------------------

if (_clicked)
{
    controller.apply_player_choice(choice_index);
}
