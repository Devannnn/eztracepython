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

#define MAX_FUNC 100
#define NAME_SIZE 100

struct frame {
  // TODO
};

// Function informations
struct Function {
  int id;
  char name[NAME_SIZE];
};

int nb_functions = 0;
struct Function functions[MAX_FUNC];

// Search for a function by name in the list
int search_function(const char* name) {
  for (int i = 0; i < nb_functions && i < MAX_FUNC; i++) {
    if (strcmp(functions[i].name, name) == 0) {
      // Found a match
      return functions[i].id;
    }
  }
  // Name not found in the list, register
  if (nb_functions < MAX_FUNC) {
    nb_functions++;
    strncpy(functions[nb_functions - 1].name, name, NAME_SIZE);
    functions[nb_functions - 1].id = ezt_otf2_register_function(name);
    return functions[nb_functions - 1].id;
  } else {
    perror("No space left in function list");
    return -1;
  }
}

void eztrace_python_enter(struct Function* function) {
  int function_id = search_function(function->name);
  EZT_OTF2_EvtWriter_Enter(evt_writer,
                           NULL,
                           ezt_get_timestamp(),
                           function_id);
}

void eztrace_python_leave(struct Function* function) {
  int function_id = search_function(function->name);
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
