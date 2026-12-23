if (!(struct_exists(this_option, "is_spacer") && this_option.is_spacer))
{
    if (struct_exists(this_option, "draw_value"))
        this_option.draw_value(this_x + 98, this_y + 13, opt_currents[this_id]);
    else
        draw_text_o(this_x + 98, this_y + 13, value);
}
draw_set_alpha(1);