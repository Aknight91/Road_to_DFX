/// @description Campaign Setup response-list layout and shared scrolling


// --------------------------------------------------
// CAMPAIGN RESPONSE LAYOUT
// --------------------------------------------------
// Measures each response using the same wrapped-text
// width and padding used by the shared button renderer.
//
// Returns button bounds in content-space coordinates.
// The scroll view controls the visible offset separately.

function campaign_response_calculate_layout(
    _buttons,
    _viewport
)
{
    if (!is_array(_buttons) || !is_struct(_viewport))
    {
        return undefined;
    }

    var _button_padding_x = 8;
    var _button_padding_y = 8;
    var _minimum_height = 54;
    var _gap = 4;

    // Reserve space for the scrollbar and its separation.
    var _scrollbar_width = 12;
    var _scrollbar_gap = 4;

    var _button_width = max(
        1,
        _viewport.width - _scrollbar_width - _scrollbar_gap
    );

    var _buttons_layout = [];
    var _content_y = _viewport.y;

    for (
        var _i = 0;
        _i < array_length(_buttons);
        _i++
    )
    {
        var _button = _buttons[_i];

        // Match the shared button renderer's wrapped text width.
        var _text_width = max(
            1,
            _button_width - (_button_padding_x * 2)
        );

        var _text_height = string_height_ext(
            _button.label,
            -1,
            _text_width
        );

        // Keep the existing 54-pixel minimum, but allow
        // longer responses to grow instead of clipping.
        var _button_height = max(
            _minimum_height,
            _text_height + (_button_padding_y * 2)
        );

        var _bounds = {
            x: _viewport.x,
            y: _content_y,
            width: _button_width,
            height: _button_height
        };

        array_push(_buttons_layout, _bounds);

        _content_y += _button_height;

        if (_i < array_length(_buttons) - 1)
        {
            _content_y += _gap;
        }
    }

    return {
        buttons: _buttons_layout,
        content_height: max(0, _content_y - _viewport.y),

        scrollbar: {
            x: _viewport.x + _viewport.width
                - _scrollbar_width,
            y: _viewport.y,
            width: _scrollbar_width,
            height: _viewport.height
        }
    };
}

/// @description Apply the current scroll offset to response buttons

function campaign_response_apply_scroll_offset(
    _buttons,
    _layout,
    _offset
)
{
    if (!is_array(_buttons)
    || !is_struct(_layout)
    || !is_array(_layout.buttons))
    {
        return false;
    }

    if (array_length(_buttons) != array_length(_layout.buttons))
    {
        return false;
    }

    for (var _i = 0; _i < array_length(_buttons); _i++)
    {
        var _content_bounds = _layout.buttons[_i];

        var _visible_bounds = {
            x: _content_bounds.x,
            y: _content_bounds.y - _offset,
            width: _content_bounds.width,
            height: _content_bounds.height
        };

        ui_button_set_bounds(
            _buttons[_i],
            _visible_bounds
        );
    }

    return true;
}