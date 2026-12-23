var _ar_loc = variable_global_exists("op_ar_max_location") ? global.op_ar_max_location : 1;
if (!global.op_pacemaker && show_overlays && (_ar_loc == 2 || _ar_loc == 5))
{
    var _ar_ms = (global.notecount > 0) ? global.minusscore : 1010000;
    var _ar_fmt = variable_global_exists("op_ar_max_format") ? global.op_ar_max_format : 0;
    var _ar_col = variable_global_exists("op_ar_max_color") ? global.op_ar_max_color : 0;
    var _ar_ge = get_score_grade(_ar_ms);
    var _ar_txt = (_ar_fmt == 1) ? string(round(_ar_ms)) : ((_ar_fmt == 2) ? (string_format(_ar_ms / 10000, 1, 2) + "%") : ((_ar_ge <= 12) ? get_grade_string(_ar_ge) : "E"));
    draw_set_halign(fa_left);
    draw_set_color(c_white);
    draw_text_o(5, 85, "MAX");
    draw_set_halign(fa_right);
    if (_ar_col == 0 && _ar_ge <= 12)
        draw_text_grade_colour(92, 84, _ar_txt, _ar_ge);
    else
        draw_text_o(92, 85, _ar_txt);
    draw_set_color(c_white);
}

if (global.op_pacemaker && show_overlays)