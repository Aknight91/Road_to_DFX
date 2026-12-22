
/// @description Controller UI - Screen Rendering Dispatcher

// --------------------------------------------------
// PRIMARY SCREEN RENDERING
// --------------------------------------------------

// ScreenManager owns the current screen.
// The dispatcher selects its renderer.

draw_primary_screen(
    screen_manager.get_current_screen(),
    id
);

// --------------------------------------------------
// CAMPAIGN SETUP - PLAYER RESPONSE BUTTONS
// --------------------------------------------------

if (screen_manager.get_current_screen() == ScreenId.CAMPAIGN_SETUP
&& campaign_reply_open)
{
    // Clip response buttons to the visible list area.
    var _previous_scissor = ui_clip_begin(
        campaign_response_viewport
    );

    for (
        var _i = 0;
        _i < array_length(campaign_response_buttons);
        _i++
    )
    {
        draw_ui_button(campaign_response_buttons[_i]);
    }

    ui_clip_end(_previous_scissor);

    // Draw the scrollbar using the shared scroll geometry.
    var _response_scrollbar =
        ui_scroll_view_get_scrollbar_layout(
            campaign_response_scroll_view
        );

    draw_result_scrollbar_ui(_response_scrollbar);
}

// --------------------------------------------------
// CAMPAIGN SETUP COMPUTER CURSOR
// --------------------------------------------------

if (screen_manager.get_current_screen() == ScreenId.CAMPAIGN_SETUP)
{
    // Draw a simple pixel-style mouse pointer.
    draw_set_color(c_black);

    draw_triangle(
        campaign_cursor_x,
        campaign_cursor_y,
        campaign_cursor_x,
        campaign_cursor_y + 18,
        campaign_cursor_x + 13,
        campaign_cursor_y + 13,
        false
    );

    draw_set_color(c_white);

    draw_triangle(
        campaign_cursor_x + 2,
        campaign_cursor_y + 3,
        campaign_cursor_x + 2,
        campaign_cursor_y + 14,
        campaign_cursor_x + 10,
        campaign_cursor_y + 12,
        false
    );

    draw_set_color(c_white);
}