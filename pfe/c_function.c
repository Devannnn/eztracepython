#include <stdio.h>

void c_print(char *func_name, int func_line_no, char *func_filename, int caller_line_no, char *caller_filename)
{
    printf("[C] Call to %s on line %d of %s from line %d of %s \n", func_name, func_line_no, func_filename, caller_line_no, caller_filename);
}
