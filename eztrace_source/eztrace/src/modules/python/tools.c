

int filtering_in_c(char** event, char** module_name, char** func_name) {

  if ((strcmp(event, 'call') == 0) || (strcmp(event, 'call') == 0)) {
    return 1;
  }

  if (strcmp(func_name, "write") == 0) {
    return 1;
  }

  return 0;
}
