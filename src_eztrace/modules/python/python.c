/* -*- c-file-style: "GNU" -*- */
/*
 * Copyright (C) CNRS, INRIA, Universite Bordeaux 1, Telecom SudParis
 * See COPYING in top-level directory.
 */

#ifndef _REENTRANT
#define _REENTRANT
#endif

#include <eztrace-core/eztrace_config.h>
#include <eztrace-instrumentation/pptrace.h>
#include <eztrace-lib/eztrace.h>
#include <eztrace-lib/eztrace_module.h>
#include <pthread.h>
#include <semaphore.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <otf2/OTF2_AttributeList.h>

/* set to 1 when all the hooks are set.
 * This is usefull in order to avoid recursive calls to mutex_lock for example
 */
static volatile int _python_initialized = 0;

#define CURRENT_MODULE pthread
DECLARE_CURRENT_MODULE;

int new_id=0;
struct function{
  int id;
  char function_name[100];
};

struct function functions[100];

int search_function(char* function_name) {
  for(int i=0; i<nb_function; i++)
    if(function_name == functions[i].name)
      return functions[i].id;


  nb_functions++;
  functions[nb_functions-1].name = function_name;
  /* register a function */

  functions[nb_functions-1].id = ezt_otf2_register_function(f->function_name);
  return   functions[nb_functions-1].id;
}

void eztrace_python_enter(struct frame * f) {
  int function_id = search_function(f->function_name);
  EZT_OTF2_EvtWriter_Enter( evt_writer,
			    NULL,	
			    ezt_get_timestamp(),
			    function_id );
}

void eztrace_python_leave(struct frame * f) {
  int function_id = search_function(f->function_name);
  EZT_OTF2_EvtWriter_Leave( evt_writer,
			    NULL,	
			    ezt_get_timestamp(),
			    function_id );
}


PPTRACE_START_INTERCEPT_FUNCTIONS(pthread)
PPTRACE_END_INTERCEPT_FUNCTIONS(pthread)

static void init_python() {
  INSTRUMENT_FUNCTIONS(pthread);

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
  EZT_REGISTER_MODULE(python, "Module for python",
		      init_python, finalize_python);
  eztrace_log(dbg_lvl_debug, "eztrace_python constructor ends\n");
}


