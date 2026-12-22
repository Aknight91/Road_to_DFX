
/// @description Gameplay choice scrolling adapter
/// Uses the shared UI scroll-view core.

// --------------------------------------------------
// GET GAMEPLAY CHOICE SCROLL STATE
// --------------------------------------------------

function gameplay_choice_scroll_state(_event)
{
    static _state = undefined;

    var _region = get_ui_regions(_event).choices;

    var _scrollbar_region = {
        x: _region.x + _region.width + 3,
        y: _region.y,
        width: 7,
        height: _region.height
    };

    // Create the shared scroll view once.
    if (!is_struct(_state))
    {
        _state = ui_scroll_view_create(
            "gameplay_choices",
            _region,
            0,
            44,
            _scrollbar_region
        );

        _state.event_ref = undefined;
    }

    // A new event starts at the top of its choices.
    if (_state.event_ref != _event)
    {
        _state.event_ref = _event;
        _state.offset = 0;
        _state.dragging = false;
        _state.grab_offset = 0;
    }

    return _state;
}


// --------------------------------------------------
// CALCULATE GAMEPLAY CHOICE CONTENT
// --------------------------------------------------

function gameplay_choice_scroll_metrics(_event)
{
    var _region = get_ui_regions(_event).choices;
    var _content_height = 0;

    if (is_struct(_event)
    && is_array(_event.choices)
    && array_length(_event.choices) > 0)
    {
        var _layout = calculate_choice_layout_flex(
            _event.choices,
            _region
        );

        var _buttons = _layout.buttons;

        var _last = _buttons[
            array_length(_buttons) - 1
        ];

        _content_height =
            (_last.y + _last.height) - _region.y;
    }

    var _state = gameplay_choice_scroll_state(_event);

    var _scrollbar_region = {
        x: _region.x + _region.width + 3,
        y: _region.y,
        width: 7,
        height: _region.height
    };

    ui_scroll_view_set_content(
        _state,
        _region,
        _content_height,
        _scrollbar_region
    );

    return {
        region: _region,
        content_height: _content_height,
        max_offset: ui_scroll_view_max_offset(_state)
    };
}


// --------------------------------------------------
// UPDATE GAMEPLAY CHOICE SCROLLING
// --------------------------------------------------

function gameplay_choice_scroll_update(_event)
{
    var _state = gameplay_choice_scroll_state(_event);

    // Refresh content measurements before processing input.
    gameplay_choice_scroll_metrics(_event);

    ui_scroll_view_update(
        _state,
        true
    );
}


// --------------------------------------------------
// PRESERVE EXISTING CLIPPING INTERFACE
// --------------------------------------------------

function gameplay_choice_begin_clip(_region)
{
    return ui_clip_begin(_region);
}


function gameplay_choice_end_clip(_previous)
{
    ui_clip_end(_previous);
}


// --------------------------------------------------
// DRAW GAMEPLAY CHOICE SCROLLBAR
// --------------------------------------------------

function gameplay_choice_draw_scrollbar(_event)
{
    gameplay_choice_scroll_metrics(_event);

    var _state = gameplay_choice_scroll_state(_event);

    var _bar = ui_scroll_view_get_scrollbar_layout(
        _state
    );

    if (!_bar.visible)
    {
        return;
    }

    var _track = _bar.track;
    var _thumb = _bar.thumb;

    draw_set_color(make_color_rgb(120, 120, 120));

    draw_rectangle(
        _track.x,
        _track.y,
        _track.x + _track.width,
        _track.y + _track.height,
        false
    );

    draw_set_color(make_color_rgb(25, 25, 110));

    draw_rectangle(
        _thumb.x,
        _thumb.y,
        _thumb.x + _thumb.width,
        _thumb.y + _thumb.height,
        false
    );

    draw_set_color(c_white);
}
