/// @description Render the Road to DFX title screen


// --------------------------------------------------
// REUSABLE TITLE MENU BUTTON DRAWING
// --------------------------------------------------

function draw_title_menu_button(
    _bounds,
    _label,
    _enabled,
    _mouse_x,
    _mouse_y
)
{
    // Disabled buttons cannot be hovered.
    var _hovered = false;

    if (_enabled)
    {
        _hovered = point_in_rectangle(
            _mouse_x,
            _mouse_y,
            _bounds.x,
            _bounds.y,
            _bounds.x + _bounds.width,
            _bounds.y + _bounds.height
        );
    }

    // Current temporary button appearance.
    // Visual styles will be separated later.

    var _fill_color;
    var _text_color;

    if (!_enabled)
    {
        _fill_color = make_color_rgb(155, 155, 155);
        _text_color = make_color_rgb(90, 90, 90);
    }
    else if (_hovered)
    {
        _fill_color = make_color_rgb(180, 205, 245);
        _text_color = c_black;
    }
    else
    {
        _fill_color = make_color_rgb(220, 220, 220);
        _text_color = c_black;
    }

    // Button background.
    draw_set_color(_fill_color);

    draw_rectangle(
        _bounds.x,
        _bounds.y,
        _bounds.x + _bounds.width,
        _bounds.y + _bounds.height,
        false
    );

    // Button border.
    draw_set_color(c_black);

    draw_rectangle(
        _bounds.x,
        _bounds.y,
        _bounds.x + _bounds.width,
        _bounds.y + _bounds.height,
        true
    );

    // Center button text.
    draw_set_color(_text_color);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_text(
        _bounds.x + (_bounds.width * 0.5),
        _bounds.y + (_bounds.height * 0.5),
        _label
    );

    // Restore alignment.
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}


// --------------------------------------------------
// TITLE SCREEN
// --------------------------------------------------

function draw_title_screen()
{
    var _layout = get_title_screen_layout(spr_title_screen);

    // --------------------------------------------------
    // BACKGROUND ARTWORK
    // --------------------------------------------------

    var _background = _layout.background;

    draw_set_color(c_white);
    draw_set_alpha(1);

    draw_sprite_stretched(
        spr_title_screen,
        0,
        _background.x,
        _background.y,
        _background.width,
        _background.height
    );


    // --------------------------------------------------
    // MENU BUTTONS
    // --------------------------------------------------

    var _mouse_x = device_mouse_x_to_gui(0);
    var _mouse_y = device_mouse_y_to_gui(0);

    // Load Game - unavailable until save mechanics exist.
    draw_title_menu_button(
        _layout.buttons.load_game,
        "LOAD GAME",
        false,
        _mouse_x,
        _mouse_y
    );

    // New Game - functional.
    draw_title_menu_button(
        _layout.buttons.new_game,
        "NEW GAME",
        true,
        _mouse_x,
        _mouse_y
    );


    // Preserve the existing keyboard hint.
    draw_set_color(c_black);
    draw_text(370, 405, "Or press ENTER");


    // Restore drawing state.
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}