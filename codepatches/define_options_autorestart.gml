var _ar_miss = "FAILED";
var _ar_good = "GOOD";
var _ar_great = "GREAT";
var _ar_crit = "CRITICAL";
try
{
    var _ar_jd = instance_create_depth(-9999, -9999, 0, obj_judgement_display);
    _ar_jd.hit(4);
    _ar_miss = _ar_jd.lastjudge;
    _ar_jd.hit(3);
    _ar_good = _ar_jd.lastjudge;
    _ar_jd.hit(2);
    _ar_great = _ar_jd.lastjudge;
    _ar_jd.hit(1);
    _ar_crit = _ar_jd.lastjudge;
    instance_destroy(_ar_jd, false);
}
catch (_ar_err)
{
}

try
{
    ini_open("system");
    if (!ini_key_exists("config", "auto_restart_mode") && ini_key_exists("config", "auto_restart"))
    {
        var _ar_legacy = ini_read_real("config", "auto_restart", 0);
        if (_ar_legacy > 0)
        {
            ini_write_real("config", "auto_restart_mode", 1);
            ini_write_real("config", "auto_restart_judge", clamp(floor(_ar_legacy) - 1, 0, 3));
        }
    }
    ini_close();
}
catch (_ar_ini_err)
{
    try
    {
        ini_close();
    }
    catch (_ar_close_err)
    {
    }
}

var _ar_mode_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Auto Restart Mode",
    get_description: function()
    {
        var _m = variable_global_exists("op_auto_restart_mode") ? global.op_auto_restart_mode : 0;
        if (_m == 1)
            return "Judgement Mode: Restarts as soon as you hit the selected Judgement Threshold or worse.";
        if (_m == 2)
            return "Grade Mode: Restarts only when achieving your Target Grade (or above) becomes impossible.";
        return "Auto Restart is disabled.";
    },
    type: 0,
    values: [
        "Disabled",
        "Judgement",
        "Grade"
    ],
    default_value: 0,
    key: "auto_restart_mode"
});

var _ar_judge_labels = [_ar_miss, _ar_good, _ar_great, _ar_crit];
var _ar_judge_colors = [c_red, c_aqua, c_lime, c_yellow];

var _ar_judge_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Judgement Threshold",
    description: "Judgement Mode: Automatically restarts upon hitting this judgement or worse.",
    type: 0,
    values: [
        _ar_miss,
        _ar_good + " or Below",
        _ar_great + " or Below",
        _ar_crit + " or Below"
    ],
    judge_labels: _ar_judge_labels,
    judge_colors: _ar_judge_colors,
    is_inactive: function()
    {
        return !variable_global_exists("op_auto_restart_mode") || global.op_auto_restart_mode != 1;
    },
    draw_value: function(arg0, arg1, arg2)
    {
        var _idx = clamp(floor(arg2), 0, 3);
        var _lbl = judge_labels[_idx];
        var _suf = (_idx == 0) ? "" : " or Below";
        var _tot = string_width(_lbl + _suf);
        var _sx = arg0 - (_tot / 2);
        draw_set_halign(fa_left);
        draw_set_color(judge_colors[_idx]);
        draw_text_o(_sx, arg1, _lbl);
        if (_suf != "")
        {
            draw_set_color(c_white);
            draw_text_o(_sx + string_width(_lbl), arg1, _suf);
        }
        draw_set_halign(fa_center);
        draw_set_color(c_white);
    },
    default_value: 0,
    key: "auto_restart_judge"
});

var _ar_grade_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Target Grade",
    description: "Grade Mode: Automatically restarts if this grade (or above) becomes mathematically impossible.",
    type: 0,
    values: [
        "D",
        "C",
        "B",
        "A",
        "AA",
        "S",
        "S+",
        "SS",
        "SS+",
        "V",
        "V+",
        "VS"
    ],
    is_inactive: function()
    {
        return !variable_global_exists("op_auto_restart_mode") || global.op_auto_restart_mode != 2;
    },
    draw_value: function(arg0, arg1, arg2)
    {
        var _idx = clamp(floor(arg2), 0, 11);
        var _enum = 11 - _idx;
        draw_set_halign(fa_center);
        draw_text_grade_colour(arg0, arg1 - 1, values[_idx], _enum);
        draw_set_color(c_white);
    },
    default_value: 5,
    key: "auto_restart_grade"
});

var _ar_sep1_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "",
    description: "",
    type: -1,
    is_spacer: true,
    read_value: function() { return 0; },
    to_string: function(arg0) { return ""; }
});

var _ar_max_loc_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Max Score Display",
    description: "Where to show your maximum achievable score/grade: Side Pace area, Top Bar, or both.",
    type: 0,
    values: [
        "Disabled",
        "With Pace",
        "Side (Always)",
        "Top Bar",
        "With Pace + Top",
        "Side + Top Bar"
    ],
    default_value: 1,
    key: "ar_max_location"
});

var _ar_max_fmt_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Max Score Format",
    description: "Display Max Score as the achievable Grade label (e.g. VS), numeric Score, or Percentage.",
    type: 0,
    values: [
        "Grade Label",
        "Score",
        "Score %"
    ],
    is_inactive: function()
    {
        return variable_global_exists("op_ar_max_location") && global.op_ar_max_location == 0;
    },
    default_value: 0,
    key: "ar_max_format"
});

var _ar_max_col_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "Max Score Color",
    description: "Colorizes the Max Score display using its grade color or plain white.",
    type: 0,
    values: [
        "Grade Color",
        "White"
    ],
    is_inactive: function()
    {
        return variable_global_exists("op_ar_max_location") && global.op_ar_max_location == 0;
    },
    default_value: 0,
    key: "ar_max_color"
});

var _ar_sep2_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "",
    description: "",
    type: -1,
    is_spacer: true,
    read_value: function() { return 0; },
    to_string: function(arg0) { return ""; }
});

var _ar_info_idx = array_length(global.system_options);
array_push(global.system_options, {
    name: "How Grade Mode Works",
    description: "Assumes all remaining notes are A.CRIT. You won't restart for dropping pace early if recovery is possible.",
    type: -1,
    read_value: function() { return 0; },
    to_string: function(arg0) { return "(Info)"; }
});

array_push(global.options_categories, {
    title: "Auto Restart",
    options: [_ar_mode_idx, _ar_judge_idx, _ar_grade_idx, _ar_sep1_idx, _ar_max_loc_idx, _ar_max_fmt_idx, _ar_max_col_idx, _ar_sep2_idx, _ar_info_idx]
});

for (var i = 0; i < array_length(global.system_options); i++)