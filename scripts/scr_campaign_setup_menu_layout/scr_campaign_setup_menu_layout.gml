
/// @description Shared campaign setup menu geometry


// --------------------------------------------------
// DIFFICULTY BUTTON GEOMETRY
// --------------------------------------------------

function get_campaign_setup_difficulty_options()
{
    var _difficulties = [
        CampaignDifficulty.EASY,
        CampaignDifficulty.MEDIUM,
        CampaignDifficulty.HARD,
        CampaignDifficulty.COW_MODE
    ];

    var _options = [];

    // Shared button dimensions
    var _button_width = 240;
    var _button_height = 28;
    var _button_gap = 8;

    // Center horizontally in the 960px GUI
    var _start_x = (960 - _button_width) / 2;
    var _start_y = 242;

    // Create one vertical column
    for (var _i = 0; _i < array_length(_difficulties); _i++)
    {
        var _button_y = _start_y
            + (_i * (_button_height + _button_gap));

        array_push(_options, {
            difficulty: _difficulties[_i],
            x: _start_x,
            y: _button_y,
            width: _button_width,
            height: _button_height
        });
    }

    return _options;
}


// --------------------------------------------------
// BACK BUTTON GEOMETRY
// --------------------------------------------------

function get_campaign_setup_back_button_bounds()
{
    return {
        x: 490,
        y: 390,
        width: 220,
        height: 44
    };
}

 // --------------------------------------------------
 // BEGIN CAMPAIGN BUTTON GEOMETRY
 // --------------------------------------------------

function get_campaign_setup_begin_button_bounds()
{
    return {
        x: 250,
        y: 390,
        width: 220,
        height: 44
    };
}

// --------------------------------------------------
// CAMPAIGN SETUP - FULL SCREEN EMAIL LAYOUT
// --------------------------------------------------

function get_campaign_setup_email_layout()
{
    var _display = {
        x: 186,
        y: 51,
        width: 590,
        height: 394
    };

    var _reply_button = {
        x: 263,
        y: 91,
        width: 62,
        height: 33
    };

    var _toolbar_buttons = [
        {
            bounds: {
                x: 192, y: 91, width: 70, height: 33
            },
            label: "New Mail",
            icon: 0,
            raised: false
        },
        {
            bounds: _reply_button,
            label: "Reply",
            icon: 1,
            raised: true
        },
        {
            bounds: {
                x: 326, y: 91, width: 75, height: 33
            },
            label: "Reply All",
            icon: 2,
            raised: false
        },
        {
            bounds: {
                x: 402, y: 91, width: 68, height: 33
            },
            label: "Forward",
            icon: 3,
            raised: false
        },
        {
            bounds: {
                x: 471, y: 91, width: 58, height: 33
            },
            label: "Print",
            icon: 4,
            raised: false
        },
        {
            bounds: {
                x: 530, y: 91, width: 60, height: 33
            },
            label: "Delete",
            icon: 5,
            raised: false
        },
        {
            bounds: {
                x: 591, y: 91, width: 85, height: 33
            },
            label: "Send/Recv",
            icon: 6,
            raised: false
        },
        {
            bounds: {
                x: 677, y: 91, width: 84, height: 33
            },
            label: "Addresses",
            icon: 7,
            raised: false
        }
    ];

    return {
        display: _display,

        title_bar: {
            x: 188,
            y: 53,
            width: 586,
            height: 19
        },

        menu_bar: {
            x: 188,
            y: 72,
            width: 586,
            height: 18
        },

        toolbar: {
            x: 188,
            y: 90,
            width: 586,
            height: 36
        },

        toolbar_buttons: _toolbar_buttons,
        reply_button: _reply_button,

        folder_pane: {
            x: 190,
            y: 128,
            width: 128,
            height: 296
        },

        message_pane: {
            x: 318,
            y: 128,
            width: 454,
            height: 296
        },

        message_header: {
            x: 321,
            y: 131,
            width: 448,
            height: 58
        },

        message_body: {
            x: 321,
            y: 192,
            width: 448,
            height: 195
        },

        attachment: {
            x: 321,
            y: 390,
            width: 448,
            height: 31
        },

        status_bar: {
            x: 188,
            y: 426,
            width: 586,
            height: 17
        }
    };
}