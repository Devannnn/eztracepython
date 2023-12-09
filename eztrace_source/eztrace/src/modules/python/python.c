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

struct frame {
  // TODO
};

// Function linked list
struct Function {
  int id;
  char name[NAME_SIZE];
  struct Function* next;
};

// Head of the linked list
struct Function* functions = NULL;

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

int filtering_in_c(char* event, char* module_name, char* func_name) {

  if ((strcmp(event, "call") == 0) || (strcmp(event, "call") == 0)) {
    return 1;
  }

  if (strcmp(func_name, "write") == 0) {
    return 1;
  }

  printf("event : %s, module_name : %s, func_name : %s \n", event, module_name, func_name);
  return 0;
}
