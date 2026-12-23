var _sp_opts = global.options_categories[tab].options;
var _sp_len = array_length(_sp_opts);
var _sp_dir = input_check_pressed(UnknownEnum.Value_13) ? -1 : 1;
var _sp_guard = 0;
while (_sp_guard < _sp_len && struct_exists(global.system_options[_sp_opts[cursor_pos]], "is_spacer") && global.system_options[_sp_opts[cursor_pos]].is_spacer)
{
    cursor_pos = (cursor_pos + _sp_dir + _sp_len) % _sp_len;
    _sp_guard++;
}
TweenFire(self, EaseOutQuint, 0, 0, 0, 40, "base_y", base_y, 38 - (cursor_pos * 23));