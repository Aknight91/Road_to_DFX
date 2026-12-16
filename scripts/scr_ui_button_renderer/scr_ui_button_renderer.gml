
/// @description Shared button visual rendering


// --------------------------------------------------
// GET BUTTON COLOR CONFIGURATION
// --------------------------------------------------

function ui_button_get_visual_config(
    _button
)
{
    var _face = make_color_rgb(225, 225, 225);
    var _text = c_black;

    var _shadow = c_black;
    var _outer = c_black;
    var _gold = c_black;
    var _inner = c_black;

    var _highlight = c_white;
    var _shade = c_black;

    // --------------------------------------------------
    // PARCHMENT STYLE
    // --------------------------------------------------

    if (_button.style == UIButtonStyle.PARCHMENT)
    {
        _face = make_color_rgb(239, 198, 119);
        _text = make_color_rgb(48, 29, 12);

        _shadow = make_color_rgb(48, 29, 14);
        _outer = make_color_rgb(96, 57, 19);
        _gold = make_color_rgb(204, 145, 52);
        _inner = make_color_rgb(119, 72, 24);

        _highlight = make_color_rgb(255, 231, 174);
        _shade = make_color_rgb(132, 82, 31);
    }

    // --------------------------------------------------
    // PRIMARY STYLE
    // --------------------------------------------------

    else if (_button.style == UIButtonStyle.PRIMARY)
    {
        if (_button.hovered)
        {
            _face = make_color_rgb(0, 0, 128);
            _text = c_white;
        }
    }

    // --------------------------------------------------
    // STANDARD STYLE
    // --------------------------------------------------

    else
    {
        if (_button.hovered)
        {
            _face = make_color_rgb(190, 210, 235);
        }
    }


    // --------------------------------------------------
    // DISABLED STATE
    // --------------------------------------------------

    if (!_button.enabled)
    {
        if (_button.style == UIButtonStyle.PARCHMENT)
        {
            _face = make_color_rgb(155, 143, 120);
            _text = make_color_rgb(85, 76, 62);
        }
        else
        {
            _face = make_color_rgb(200, 200, 200);
            _text = make_color_rgb(110, 110, 110);
        }
    }

    // --------------------------------------------------
    // PRESSED STATE
    // --------------------------------------------------

    else if (_button.pressed)
    {
        if (_button.style == UIButtonStyle.PARCHMENT)
        {
            _face = make_color_rgb(211, 165, 91);
        }
        else
        {
            _face = make_color_rgb(160, 185, 220);
        }
    }

    // --------------------------------------------------
    // SELECTED STATE
    // --------------------------------------------------

    if (_button.selected && _button.enabled)
    {
        if (_button.style == UIButtonStyle.PARCHMENT)
        {
            _face = make_color_rgb(252, 220, 151);
        }
        else
        {
            _face = make_color_rgb(150, 180, 215);
        }
    }

    return {
        face: _face,
        text: _text,

        shadow: _shadow,
        outer: _outer,
        gold: _gold,
        inner: _inner,

        highlight: _highlight,
        shade: _shade
    };
}


// --------------------------------------------------
// DRAW BUTTON
// --------------------------------------------------

function draw_ui_button(
    _button
)
{
    if (!is_struct(_button))
    {
        return;
    }

    if (!_button.visible)
    {
        return;
    }

    var _config = ui_button_get_visual_config(_button);

    var _x1 = _button.x;
    var _y1 = _button.y;
    var _x2 = _x1 + _button.width;
    var _y2 = _y1 + _button.height;


    // --------------------------------------------------
    // PARCHMENT / BEVELED FRAME
    // --------------------------------------------------

    if (_button.style == UIButtonStyle.PARCHMENT)
    {
        // Drop shadow.
        draw_set_color(_config.shadow);

        draw_rectangle(
            _x1 + 3,
            _y1 + 4,
            _x2 + 3,
            _y2 + 4,
            false
        );

        // Outer frame.
        draw_set_color(_config.outer);

        draw_rectangle(
            _x1,
            _y1,
            _x2,
            _y2,
            false
        );

        // Gold border.
        draw_set_color(_config.gold);

        draw_rectangle(
            _x1 + 2,
            _y1 + 2,
            _x2 - 2,
            _y2 - 2,
            false
        );

        // Parchment face.
        draw_set_color(_config.face);

        draw_rectangle(
            _x1 + 6,
            _y1 + 6,
            _x2 - 6,
            _y2 - 6,
            false
        );

        // Inner border.
        draw_set_color(_config.inner);

        draw_rectangle(
            _x1 + 6,
            _y1 + 6,
            _x2 - 6,
            _y2 - 6,
            true
        );

        // Upper and left highlight.
        draw_set_color(_config.highlight);

        draw_line(
            _x1 + 8,
            _y1 + 8,
            _x2 - 8,
            _y1 + 8
        );

        draw_line(
            _x1 + 8,
            _y1 + 8,
            _x1 + 8,
            _y2 - 8
        );

        // Lower and right shadow.
        draw_set_color(_config.shade);

        draw_line(
            _x1 + 8,
            _y2 - 8,
            _x2 - 8,
            _y2 - 8
        );

        draw_line(
            _x2 - 8,
            _y1 + 8,
            _x2 - 8,
            _y2 - 8
        );
    }

    // --------------------------------------------------
    // STANDARD / PRIMARY FRAME
    // --------------------------------------------------

    else
    {
        draw_set_color(_config.face);

        draw_rectangle(
            _x1,
            _y1,
            _x2,
            _y2,
            false
        );

        draw_set_color(c_black);

        draw_rectangle(
            _x1,
            _y1,
            _x2,
            _y2,
            true
        );
    }


    // --------------------------------------------------
    // BUTTON TEXT
    // --------------------------------------------------

    draw_set_color(_config.text);

    switch (_button.text_mode)
    {
        case UIButtonTextMode.WRAPPED:

            draw_set_halign(fa_left);
            draw_set_valign(fa_top);

            draw_text_ext(
                _x1 + 8,
                _y1 + 8,
                _button.label,
                -1,
                _button.width - 16
            );

            break;


        case UIButtonTextMode.LEFT:

            draw_set_halign(fa_left);
            draw_set_valign(fa_middle);

            draw_text(
                _x1 + 10,
                _y1 + (_button.height * 0.5),
                _button.label
            );

            break;


        default:

            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);

            draw_text(
                _x1 + (_button.width * 0.5),
                _y1 + (_button.height * 0.5),
                _button.label
            );

            break;
    }


    // --------------------------------------------------
    // RESTORE DRAW STATE
    // --------------------------------------------------

    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
