
/// @description Reusable scroll-view state, input, and geometry

// --------------------------------------------------
// CREATE SCROLL VIEW
// --------------------------------------------------

function ui_scroll_view_create(
    _id,
    _viewport,
    _content_height,
    _wheel_step,
    _scrollbar_region
)
{
    if (!is_struct(_viewport)
    || !is_struct(_scrollbar_region))
    {
        show_debug_message(
            "UI SCROLL ERROR: Invalid viewport or scrollbar region."
        );

        return undefined;
    }

    return {
        id: _id,

        viewport: _viewport,
        scrollbar_region: _scrollbar_region,

        content_height: max(0, _content_height),
        offset: 0,

        wheel_step: max(1, _wheel_step),

        dragging: false,
        grab_offset: 0
    };
}


// --------------------------------------------------
// UPDATE SCROLL VIEW CONTENT AND GEOMETRY
// --------------------------------------------------

function ui_scroll_view_set_content(
    _view,
    _viewport,
    _content_height,
    _scrollbar_region
)
{
    if (!is_struct(_view)
    || !is_struct(_viewport)
    || !is_struct(_scrollbar_region))
    {
        return false;
    }

    _view.viewport = _viewport;
    _view.scrollbar_region = _scrollbar_region;

    _view.content_height = max(0, _content_height);

    _view.offset = clamp(
        _view.offset,
        0,
        ui_scroll_view_max_offset(_view)
    );

    return true;
}


// --------------------------------------------------
// GET MAXIMUM SCROLL DISTANCE
// --------------------------------------------------

function ui_scroll_view_max_offset(_view)
{
    if (!is_struct(_view))
    {
        return 0;
    }

    return max(
        0,
        _view.content_height - _view.viewport.height
    );
}


// --------------------------------------------------
// CALCULATE SCROLLBAR GEOMETRY
// --------------------------------------------------

function ui_scroll_view_get_scrollbar_layout(_view)
{
    if (!is_struct(_view))
    {
        return undefined;
    }

    var _track = {
        x: _view.scrollbar_region.x,
        y: _view.scrollbar_region.y,
        width: _view.scrollbar_region.width,
        height: _view.scrollbar_region.height
    };

    var _max_offset = ui_scroll_view_max_offset(_view);

    var _visible = (
        _max_offset > 0
        && _track.width > 0
        && _track.height > 0
    );

    var _thumb_height = 0;
    var _thumb_y = _track.y;
    var _thumb_travel = 0;

    if (_visible)
    {
        _thumb_height = min(
            _track.height,
            max(
                18,
                _track.height
                * _track.height
                / _view.content_height
            )
        );

        _thumb_travel = _track.height - _thumb_height;

        var _ratio = clamp(
            _view.offset / _max_offset,
            0,
            1
        );

        _thumb_y += _ratio * _thumb_travel;
    }

    return {
        visible: _visible,
        max_offset: _max_offset,
        thumb_travel: _thumb_travel,

        track: _track,

        thumb: {
            x: _track.x,
            y: _thumb_y,
            width: _track.width,
            height: _thumb_height
        }
    };
}


// --------------------------------------------------
// UPDATE SCROLL INPUT
// Call once per Step for each active scroll view.
// --------------------------------------------------

function ui_scroll_view_update(
    _view,
    _input_allowed
)
{
    if (!is_struct(_view))
    {
        return;
    }

    var _max_offset = ui_scroll_view_max_offset(_view);

    _view.offset = clamp(
        _view.offset,
        0,
        _max_offset
    );

    // No scrolling is necessary.
    if (_max_offset <= 0)
    {
        _view.offset = 0;
        _view.dragging = false;
        return;
    }

    // Stop active dragging if another screen owns input.
    if (!_input_allowed)
    {
        _view.dragging = false;
        return;
    }

    var _mouse_x = device_mouse_x_to_gui(0);
    var _mouse_y = device_mouse_y_to_gui(0);

    var _viewport = _view.viewport;

    // --------------------------------------------------
    // MOUSE WHEEL
    // --------------------------------------------------

    var _mouse_over_viewport = point_in_rectangle(
        _mouse_x,
        _mouse_y,
        _viewport.x,
        _viewport.y,
        _viewport.x + _viewport.width,
        _viewport.y + _viewport.height
    );

    if (_mouse_over_viewport)
    {
        if (mouse_wheel_down())
        {
            _view.offset += _view.wheel_step;
        }
        else if (mouse_wheel_up())
        {
            _view.offset -= _view.wheel_step;
        }
    }

    _view.offset = clamp(
        _view.offset,
        0,
        _max_offset
    );

    // --------------------------------------------------
    // SCROLLBAR THUMB DRAGGING
    // --------------------------------------------------

    var _bar = ui_scroll_view_get_scrollbar_layout(_view);

    if (!_bar.visible)
    {
        _view.dragging = false;
        return;
    }

    var _thumb = _bar.thumb;
    var _track = _bar.track;

    // Begin dragging when the thumb is clicked.
    if (mouse_check_button_pressed(mb_left)
    && point_in_rectangle(
        _mouse_x,
        _mouse_y,
        _thumb.x,
        _thumb.y,
        _thumb.x + _thumb.width,
        _thumb.y + _thumb.height
    ))
    {
        _view.dragging = true;

        _view.grab_offset =
            _mouse_y - _thumb.y;
    }

    // Update the thumb while the mouse is held.
    if (_view.dragging)
    {
        if (mouse_check_button(mb_left))
        {
            var _new_thumb_y = clamp(
                _mouse_y - _view.grab_offset,
                _track.y,
                _track.y + _bar.thumb_travel
            );

            if (_bar.thumb_travel > 0)
            {
                _view.offset = (
                    (_new_thumb_y - _track.y)
                    / _bar.thumb_travel
                ) * _bar.max_offset;
            }
        }
        else
        {
            _view.dragging = false;
        }
    }

    _view.offset = clamp(
        _view.offset,
        0,
        _max_offset
    );
}
