/// @description Campaign Summary layout and shared scroll-view adapter
/// Scroll behavior is owned by scr_ui_scroll_view.


// --------------------------------------------------
// CAMPAIGN SUMMARY CONTENT METRICS
// --------------------------------------------------

function campaign_summary_scroll_metrics(_message)
{
    var _summary = get_ui_regions().campaign_summary;
    var _viewport = _summary.message;

    var _content_height = 0;

    if (_message != "")
    {
        _content_height = string_height_ext(
            _message,
            -1,
            _viewport.width
        );
    }

    var _scrollbar_region = {
        x: _summary.scrollbar.x,
        y: _viewport.y,
        width: _summary.scrollbar.width,
        height: _viewport.height
    };

    return {
        viewport: _viewport,
        content_height: _content_height,
        scrollbar: _scrollbar_region
    };
}


// --------------------------------------------------
// CAMPAIGN SUMMARY SCROLL UPDATE
// --------------------------------------------------

function campaign_summary_scroll_update(
    _game,
    _screen_at_step_start
)
{
    var _state = _game.campaign_summary_scroll_data;
    var _view = _state.view;

    // Reset lifecycle state between campaigns.
    if (_game.get_campaign_phase() != CampaignPhase.FINISHED)
    {
        _state.active = false;

        ui_scroll_view_update(
            _view,
            false
        );

        return;
    }

    var _outcome = _game.get_campaign_outcome();
    var _message = _game.result_message;

    // A new outcome or message starts at the top.
    if (!_state.active
    || _state.outcome != _outcome
    || _state.message != _message)
    {
        _state.active = true;
        _state.outcome = _outcome;
        _state.message = _message;

        _view.offset = 0;
        _view.dragging = false;
        _view.grab_offset = 0;
    }

    // Measure the current summary content.
    var _metrics = campaign_summary_scroll_metrics(
        _message
    );

    // Synchronize the shared scroll view.
    ui_scroll_view_set_content(
        _view,
        _metrics.viewport,
        _metrics.content_height,
        _metrics.scrollbar
    );

    // Only process input when gameplay owns the screen.
    var _input_allowed = (
        _screen_at_step_start == ScreenId.GAMEPLAY
        && _game.screen_manager.can_receive_input(
            ScreenId.GAMEPLAY
        )
    );

    // The shared core owns wheel input, dragging,
    // offset limits, and scrollbar behavior.
    ui_scroll_view_update(
        _view,
        _input_allowed
    );
}