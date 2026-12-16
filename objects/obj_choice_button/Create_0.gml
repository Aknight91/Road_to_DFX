
/// @description Initialize reusable gameplay choice button


// --------------------------------------------------
// GAME CONTROLLER
// --------------------------------------------------

controller = noone;


// --------------------------------------------------
// CHOICE IDENTIFICATION
// --------------------------------------------------

choice_index = -1;
choice_label = "";


// --------------------------------------------------
// BUTTON GEOMETRY
// --------------------------------------------------

button_x = 370;
button_y = 260;

button_width = 550;
button_height = 30;


// --------------------------------------------------
// BUTTON PRESENTATION
// --------------------------------------------------

button_style = UIButtonStyle.STANDARD;

is_hovered = false;


// --------------------------------------------------
// SHARED BUTTON DEFINITION
// --------------------------------------------------

button_ui_state = ui_button_create(
    "gameplay_choice",
    choice_label,
    {
        x: button_x,
        y: button_y,
        width: button_width,
        height: button_height
    },
    button_style,
    true,
    undefined,
    UIButtonTextMode.WRAPPED
);
