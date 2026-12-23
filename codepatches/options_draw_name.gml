draw_set_alpha((struct_exists(this_option, "is_inactive") && this_option.is_inactive()) ? 0.4 : 1);
if (!(struct_exists(this_option, "is_spacer") && this_option.is_spacer))
    draw_text_o(this_x + 98, this_y + 3, this_option.name);