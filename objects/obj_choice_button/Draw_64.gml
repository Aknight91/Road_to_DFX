
/// @description Draw clipped gameplay choice using shared UI renderer


// --------------------------------------------------
// VALIDATE CONTROLLER
// --------------------------------------------------

if (!instance_exists(controller))
{
    exit;
}


// --------------------------------------------------
// VALIDATE SCREEN
// --------------------------------------------------

if (controller.screen_manager.get_current_screen()
    != ScreenId.GAMEPLAY)
{
    exit;
}


// --------------------------------------------------
// VALIDATE CAMPAIGN PHASE
// --------------------------------------------------

if (controller.get_campaign_phase()
    != CampaignPhase.CHOOSING)
{
    exit;
}


// --------------------------------------------------
// VALIDATE CHOICE
// --------------------------------------------------

if (choice_index < 0)
{
    exit;
}


// --------------------------------------------------
// GET CURRENT EVENT AND VIEWPORT
// --------------------------------------------------

var _event = controller.get_current_campaign_event();

if (!is_struct(_event))
{
    exit;
}

var _region = get_ui_regions(_event).choices;

var _scroll = gameplay_choice_scroll_state(_event).offset;

var _visible_y = button_y - _scroll;


// --------------------------------------------------
// SKIP FULLY INVISIBLE BUTTONS
// --------------------------------------------------

if (_visible_y + button_height <= _region.y
|| _visible_y >= _region.y + _region.height)
{
    exit;
}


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


// Preserve the interaction state calculated in Step.
button_ui_state.hovered = is_hovered;


// --------------------------------------------------
// CLIP TO CHOICE VIEWPORT
// --------------------------------------------------

var _previous_scissor = gameplay_choice_begin_clip(_region);


// --------------------------------------------------
// SHARED BUTTON RENDERING
// --------------------------------------------------

draw_ui_button(button_ui_state);


// --------------------------------------------------
// RESTORE GPU CLIPPING STATE
// --------------------------------------------------

gameplay_choice_end_clip(_previous_scissor);
