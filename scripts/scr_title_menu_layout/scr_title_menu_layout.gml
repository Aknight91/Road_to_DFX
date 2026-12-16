/// @description Shared title-screen layout configuration

function get_title_screen_layout(_background_sprite)
{
    // --------------------------------------------------
    // BACKGROUND BOUNDS
    // --------------------------------------------------

    var _gui_width = 960;
    var _gui_height = 540;

    // Fit artwork without distortion or cropping.
    var _scale = min(
        _gui_width / sprite_get_width(_background_sprite),
        _gui_height / sprite_get_height(_background_sprite)
    );

    var _background_width =
        sprite_get_width(_background_sprite) * _scale;

    var _background_height =
        sprite_get_height(_background_sprite) * _scale;

    var _background = {
        x: (_gui_width - _background_width) * 0.5,
        y: (_gui_height - _background_height) * 0.5,
        width: _background_width,
        height: _background_height
    };


    // --------------------------------------------------
    // TITLE MENU BUTTON LAYOUT
    // --------------------------------------------------

    var _button_width = _background.width * 0.24;
    var _button_height = _background.height * 0.082;
    var _button_gap = _background.width * 0.053;

    var _group_width =
        (_button_width * 2) + _button_gap;

    var _button_left =
        _background.x
        + (_background.width - _group_width) * 0.5;

    var _button_y =
        _background.y
        + _background.height
        - _button_height
        - (_background.height * 0.022);


    // --------------------------------------------------
    // RETURN SHARED LAYOUT
    // --------------------------------------------------

    return {
        background: _background,

        buttons: {
		    new_game: {
		        x: _button_left,
		        y: _button_y,
		        width: _button_width,
		        height: _button_height,
		        enabled: true
		    },

		    load_game: {
		        x: _button_left + _button_width + _button_gap,
		        y: _button_y,
		        width: _button_width,
		        height: _button_height,
		        enabled: false
		    }
		}
    };
}


// --------------------------------------------------
// LEGACY COMPATIBILITY
// --------------------------------------------------

function get_title_start_button_bounds()
{
    var _layout = get_title_screen_layout(spr_title_screen);

    return _layout.buttons.new_game;
}