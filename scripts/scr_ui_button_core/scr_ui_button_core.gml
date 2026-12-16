
/// @description Shared button data and interaction logic


// --------------------------------------------------
// BUTTON STYLE IDENTIFIERS
// --------------------------------------------------

enum UIButtonStyle
{
    STANDARD,
    PRIMARY,
    PARCHMENT
}


// --------------------------------------------------
// BUTTON TEXT ALIGNMENT
// --------------------------------------------------

enum UIButtonTextMode
{
    CENTER,
    LEFT,
    WRAPPED
}


// --------------------------------------------------
// CREATE BUTTON DEFINITION
// --------------------------------------------------

function ui_button_create(
    _id,
    _label,
    _bounds,
    _style,
    _enabled,
    _action,
    _text_mode
)
{
    if (!is_struct(_bounds))
    {
        show_debug_message(
            "UI BUTTON ERROR: Invalid button bounds."
        );

        return undefined;
    }

    return {
        id: _id,
        label: _label,

        x: _bounds.x,
        y: _bounds.y,
        width: _bounds.width,
        height: _bounds.height,

        style: _style,
        text_mode: _text_mode,

        enabled: _enabled,
        visible: true,
        selected: false,

        hovered: false,
        pressed: false,
        clicked: false,

        action: _action
    };
}


// --------------------------------------------------
// TEST POINTER POSITION AGAINST BUTTON
// --------------------------------------------------

function ui_button_contains_point(
    _button,
    _mouse_x,
    _mouse_y
)
{
    if (!is_struct(_button))
    {
        return false;
    }

    if (!_button.visible)
    {
        return false;
    }

    return point_in_rectangle(
        _mouse_x,
        _mouse_y,
        _button.x,
        _button.y,
        _button.x + _button.width,
        _button.y + _button.height
    );
}


// --------------------------------------------------
// UPDATE BUTTON INTERACTION STATE
// --------------------------------------------------

function ui_button_update_state(
    _button,
    _input_allowed,
    _mouse_x,
    _mouse_y,
    _mouse_down,
    _mouse_pressed
)
{
    if (!is_struct(_button))
    {
        return false;
    }

    // Clear transient input states.
    _button.hovered = false;
    _button.pressed = false;
    _button.clicked = false;

    // Hidden and disabled buttons cannot receive input.
    if (!_button.visible || !_button.enabled || !_input_allowed)
    {
        return false;
    }

    // Determine hover state.
    _button.hovered = ui_button_contains_point(
        _button,
        _mouse_x,
        _mouse_y
    );

    // Pressed means held down while over the button.
    _button.pressed =
        _button.hovered && _mouse_down;

    // Preserve the project's existing press-to-activate behavior.
    _button.clicked =
        _button.hovered && _mouse_pressed;

    return _button.clicked;
}


// --------------------------------------------------
// UPDATE A GROUP OF BUTTONS
// --------------------------------------------------

function ui_button_update_group(
    _buttons,
    _input_allowed,
    _mouse_x,
    _mouse_y,
    _mouse_down,
    _mouse_pressed
)
{
    if (!is_array(_buttons))
    {
        return undefined;
    }

    var _clicked_button = undefined;

    // Process buttons in drawing order.
    // If buttons overlap, the last visible button
    // in the array receives the click.
    for (
        var _i = 0;
        _i < array_length(_buttons);
        _i++
    )
    {
        var _button = _buttons[_i];

        if (ui_button_update_state(
            _button,
            _input_allowed,
            _mouse_x,
            _mouse_y,
            _mouse_down,
            _mouse_pressed
        ))
        {
            _clicked_button = _button;
        }
    }

    return _clicked_button;
}


// --------------------------------------------------
// UPDATE BUTTON ENABLED STATE
// --------------------------------------------------

function ui_button_set_enabled(
    _button,
    _enabled
)
{
    if (!is_struct(_button))
    {
        return false;
    }

    _button.enabled = _enabled;

    if (!_enabled)
    {
        _button.hovered = false;
        _button.pressed = false;
        _button.clicked = false;
    }

    return true;
}


// --------------------------------------------------
// UPDATE BUTTON SELECTION STATE
// --------------------------------------------------

function ui_button_set_selected(
    _button,
    _selected
)
{
    if (!is_struct(_button))
    {
        return false;
    }

    _button.selected = _selected;

    return true;
}


// --------------------------------------------------
// UPDATE BUTTON POSITION AND DIMENSIONS
// --------------------------------------------------

function ui_button_set_bounds(
    _button,
    _bounds
)
{
    if (!is_struct(_button) || !is_struct(_bounds))
    {
        return false;
    }

    _button.x = _bounds.x;
    _button.y = _bounds.y;
    _button.width = _bounds.width;
    _button.height = _bounds.height;

    return true;
}
