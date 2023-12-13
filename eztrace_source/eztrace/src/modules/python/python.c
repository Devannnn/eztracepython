/* -*- c-file-style: "GNU" -*- */
/*
 */

#ifndef _REENTRANT
#define _REENTRANT
#endif

#include <errno.h>
#include <eztrace-core/eztrace_config.h>
#include <eztrace-instrumentation/pptrace.h>
#include <eztrace-lib/eztrace.h>
#include <eztrace-lib/eztrace_module.h>
#include <otf2/OTF2_AttributeList.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

static volatile int _python_initialized = 0;

#define CURRENT_MODULE python
DECLARE_CURRENT_MODULE;

#define NAME_SIZE 100

struct filters {
  int function_count;
  char** functions_filter;
  int module_count;
  char** modules_filter;
  int source_filter;
  int caller_filter;
};

// Function linked list
struct Function {
  int id;
  char name[NAME_SIZE];
  struct Function* next;
};

// Head of the linked list
struct Function* functions = NULL;
struct filters my_filters;

// Function counter
int nb_functions = 0;

void add_function(const char* name) {
  struct Function* new_function = (struct Function*)malloc(sizeof(struct Function));
  if (new_function == NULL) {
    perror("Failed to allocate memory for a new function");
    exit(EXIT_FAILURE);
  }
  strncpy(new_function->name, name, NAME_SIZE);
  new_function->id = ezt_otf2_register_function(name);
  new_function->next = functions;
  functions = new_function;
  nb_functions++;
}

// Search for a function by name in the linked list
int search_function(const char* name) {
  struct Function* current = functions;
  while (current != NULL) {
    if (strcmp(current->name, name) == 0) {
      // Found a match
      return current->id;
    }
    current = current->next;
  }
  // Name not found in the list, register
  add_function(name);
  return functions->id;
}

void free_list() {
  struct Function* current = functions;
  while (current != NULL) {
    struct Function* next = current->next;
    free(current);
    current = next;
  }
  nb_functions = 0;
}

void register_filters(const int function_list_size, const char* function_list[],
                      const int module_list_size, const char* module_list[],
                      const int source_filter,
                      const int caller_filter) {
  // Registers functions filter
  my_filters.function_count = function_list_size;
  my_filters.functions_filter = malloc(function_list_size * sizeof(char*));
  if (my_filters.functions_filter == NULL) {
    perror("Failed to allocate memory for the function filter");
    exit(EXIT_FAILURE);
  }
  for (int i = 0; i < function_list_size; i++) {
    my_filters.functions_filter[i] = strdup(function_list[i]);
    if (my_filters.functions_filter[i] == NULL) {
      perror("Failed to allocate memory for function name");
      exit(EXIT_FAILURE);
    }
  }

  // Registers modules filter
  my_filters.module_count = module_list_size;
  my_filters.modules_filter = malloc(module_list_size * sizeof(char*));
  if (my_filters.modules_filter == NULL) {
    perror("Failed to allocate memory for the module filter");
    exit(EXIT_FAILURE);
  }
  for (int i = 0; i < module_list_size; i++) {
    my_filters.modules_filter[i] = strdup(module_list[i]);
    if (my_filters.modules_filter[i] == NULL) {
      perror("Failed to allocate memory for module name");
      exit(EXIT_FAILURE);
    }
  }

  // Register boolean filters
  my_filters.source_filter = source_filter;
  my_filters.caller_filter = caller_filter;
}

void unregister_filters() {
  for (int i = 0; i < my_filters.function_count; i++) {
    free(my_filters.functions_filter[i]);
  }
  for (int i = 0; i < my_filters.module_count; i++) {
    free(my_filters.modules_filter[i]);
  }
  free(my_filters.functions_filter);
  free(my_filters.modules_filter);
}

void print_filters() {
  printf("%s\n", "Function Filter :");
  for (int i = 0; i < my_filters.function_count; i++) {
    puts(my_filters.functions_filter[i]);
  }
  printf("%s\n", "Module Filter :");
  for (int i = 0; i < my_filters.module_count; i++) {
    puts(my_filters.modules_filter[i]);
  }
  printf("Source filter = %d", my_filters.source_filter);
  printf("Caller filter = %d", my_filters.caller_filter);
}

void eztrace_python_enter(char* function_name) {
  int function_id = search_function(function_name);
  EZT_OTF2_EvtWriter_Enter(evt_writer,
                           NULL,
                           ezt_get_timestamp(),
                           function_id);
}

void eztrace_python_leave(char* function_name) {
  int function_id = search_function(function_name);
  EZT_OTF2_EvtWriter_Leave(evt_writer,
                           NULL,
                           ezt_get_timestamp(),
                           function_id);
}

PPTRACE_START_INTERCEPT_FUNCTIONS(python)
PPTRACE_END_INTERCEPT_FUNCTIONS(python)

static void init_python() {
  INSTRUMENT_FUNCTIONS(python);

  if (eztrace_autostart_enabled())
    eztrace_start();

  _python_initialized = 1;
}

static void finalize_python() {
  _python_initialized = 0;

  eztrace_stop();
}

static void _python_init(void) __attribute__((constructor));
static void _python_init(void) {
  eztrace_log(dbg_lvl_debug, "eztrace_python constructor starts\n");
  EZT_REGISTER_MODULE(python, "Module for python functions",
                      init_python, finalize_python);
  eztrace_log(dbg_lvl_debug, "eztrace_pythonconstructor ends\n");
}

int filter_function(char* func_name, char* functions_to_trace[], int length_functions_to_trace) {
  if (length_functions_to_trace == 0) {
    return 0;
  }
  for (int i = 0; i < length_functions_to_trace; ++i) {
    if (strcmp(func_name, functions_to_trace[i]) == 0) {
      return 0;
    }
  }
  return 1;
}

int filtering_in_c(char* event, char* module_name, char* func_name, int use_source_only, char* source_module_name, char** functions_to_trace, int length_functions_to_trace) {
  // events filter
  if ((strcmp(event, "call") != 0) && (strcmp(event, "return") != 0)) {
    return 1;
  }
  // importlib filter
  if (strncmp(module_name, "importlib", strlen("importlib"))) {
    return 1;
  }
  // write filter
  if (strcmp(func_name, "write") == 0) {
    return 1;
  }
  // source filter
  if ((use_source_only != 0) && (strcmp(module_name, source_module_name) != 0)) {
    return 1;
  }
  // module filter
  return filter_function(func_name, functions_to_trace, length_functions_to_trace);
}
