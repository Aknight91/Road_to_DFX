
/// @description Render the Road to DFX title screen


// --------------------------------------------------
// TITLE SCREEN
// --------------------------------------------------

function draw_title_screen(_game)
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

    // Load Game - unavailable until save mechanics exist.
    draw_ui_button(_game.title_load_game_button);

    // New Game - functional.
    draw_ui_button(_game.title_new_game_button);


    // --------------------------------------------------
    // RESTORE DRAWING STATE
    // --------------------------------------------------

    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
