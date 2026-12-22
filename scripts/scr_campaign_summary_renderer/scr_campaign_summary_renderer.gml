/// @description Draw final campaign outcomes within the shared four-panel UI
/// Project bars and dates remain in the permanent lower-left HUD.
/// Content geometry comes from scr_ui_regions; scrolling is UI-owned.

function draw_campaign_summary(
    _outcome,
    _game_message,
    _result_message,
    _stats,
    _scroll_view
)
{
    if (_outcome == CampaignOutcome.NONE)
    {
        return;
    }

    // The lower-left project-status HUD already renders _stats.
    var _summary = get_ui_regions().campaign_summary;
    var _heading = _game_message;

    if (_outcome == CampaignOutcome.FAILURE)
    {
        _heading = "PROJECT FAILURE!";
    }

    draw_set_color(c_black);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    draw_text(
        _summary.title.x,
        _summary.title.y,
        "ROAD TO DFX"
    );

    // Constrain unusually long outcome headings to their region.
    var _previous = ui_clip_begin(_summary.heading);

    draw_text_ext(
        _summary.heading.x,
        _summary.heading.y,
        _heading,
        -1,
        _summary.heading.width
    );

    ui_clip_end(_previous);

    // Draw the full message using the existing clipped renderer.
    draw_clipped_result_text(
        _result_message,
        _summary.message,
        _summary.message.y,
        _scroll_view.offset
    );

    // Use the shared scroll core for scrollbar geometry.
    var _scrollbar =
        ui_scroll_view_get_scrollbar_layout(_scroll_view);

    draw_result_scrollbar_ui(_scrollbar);

    draw_set_color(c_white);
}