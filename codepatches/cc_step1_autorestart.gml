timediff = 0;

if (variable_global_exists("op_auto_restart_mode") && global.op_auto_restart_mode > 0 && !global.op_autoplay && !global.paused && !done && !(variable_global_exists("failed") && global.failed))
{
    var _ar_hit = false;
    var _ar_crit = global.count_early_crit + global.count_late_crit;
    var _ar_great = global.count_early_great + global.count_late_great;
    var _ar_good = global.count_early_good + global.count_late_good;
    var _ar_miss = global.count_early_miss + global.count_late_miss;

    if (global.op_auto_restart_mode == 1)
    {
        var _ar_judge = variable_global_exists("op_auto_restart_judge") ? global.op_auto_restart_judge : 0;

        if (_ar_miss > 0)
            _ar_hit = true;
        else if (_ar_judge >= 1 && _ar_good > 0)
            _ar_hit = true;
        else if (_ar_judge >= 2 && _ar_great > 0)
            _ar_hit = true;
        else if (_ar_judge >= 3 && _ar_crit > 0)
            _ar_hit = true;
    }
    else if (global.op_auto_restart_mode == 2 && global.notecount > 0)
    {
        var _ar_grade_thresholds = [600000, 800000, 850000, 900000, 950000, 980000, 990000, 1000000, 1004000, 1008000, 1009000, 1010000];
        var _ar_grade_idx = variable_global_exists("op_auto_restart_grade") ? clamp(floor(global.op_auto_restart_grade), 0, array_length(_ar_grade_thresholds) - 1) : 5;
        var _ar_target_score = _ar_grade_thresholds[_ar_grade_idx];
        var _ar_loss = ((_ar_crit * 0.01) + (_ar_great * 0.26) + (_ar_good * 0.51) + (_ar_miss * 1.01)) * global.notevalue;
        var _ar_max_score = 1010000 - _ar_loss;

        if ((_ar_max_score + 0.0001) < _ar_target_score)
            _ar_hit = true;
    }

    if (_ar_hit && can_pause && !(global.course_mode && global.current_course_index > 0) && !global.multiplayerLobby && !((global.in_soundscan && global.soundscan_boosting > 0) || global.decrypt_mode.index == 12))
    {
        with (o_transition_diamond)
        {
            if (struct_exists(self, "callback"))
                call_cancel(callback);
        }

        global.transition_occuring = false;
        instance_destroy(o_transition_diamond);
        audio_stop_all();
        room_restart();
        exit;
    }
}