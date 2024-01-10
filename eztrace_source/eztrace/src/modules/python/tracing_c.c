#include <stdio.h>
#include <string.h>


extern void eztrace_python_enter(const char* func_name);
extern void eztrace_python_leave(const char* func_name);

struct Filters {
    int source_filter;
    int caller_filter;
    const char* base_module;
    const char** functions;
    const char** modules;
};


struct Filters dic_filter;

// Function to filter events
int filtering(const char* module_name, const char* func_name, const char* event) {
    // Events filter
    if (strcmp(event, "call") != 0 && strcmp(event, "return") != 0) {
        return 0;
    }

    // Importlib filter
    const char* module_name_global = module_name ? module_name : "";
    if (strncmp(module_name_global, "importlib", strlen("importlib")) == 0) {
        return 0;
    }

    // Write filter
    if (strcmp(func_name, "write") == 0) {
        return 0;
    }

    // Source filter
    if (dic_filter.source_filter && strcmp(module_name_global, dic_filter.base_module) != 0) {
        return 0; 
    }

    // Caller filter
    if (dic_filter.caller_filter) {
        // Assuming caller_name is a global variable or obtained elsewhere
        const char* caller_name = "";  // Replace with actual value
        if (strcmp(caller_name, "") == 0) {
            return 0; 
        }
    }

    // Function filter
    const char** functions_to_trace = dic_filter.functions;
    if (functions_to_trace != NULL) {
        int i;
        for (i = 0; functions_to_trace[i] != NULL; i++) {
            if (strcmp(func_name, functions_to_trace[i]) == 0) {
                break;  
            }
        }
        if (functions_to_trace[i] == NULL) {
            return 0;  
        }
    }

    // Module filter
    const char** modules_to_trace = dic_filter.modules;
    if (modules_to_trace != NULL) {
        int i;
        for (i = 0; modules_to_trace[i] != NULL; i++) {
            if (strcmp(module_name_global, modules_to_trace[i]) == 0) {
                break;
            }
        }
        if (modules_to_trace[i] == NULL) {
            return 0;  
        }
    }

    return 1; 
}


void tracer(const char* module_name, const char* func_name, const char* event) {
    // FILTERING
    if (filtering(module_name, func_name, event) != 1) {
        return;
    }

    // TRACING
    if (strcmp(event, "call") == 0) {
        eztrace_python_enter(func_name);
    } else if (strcmp(event, "return") == 0) {
        eztrace_python_leave(func_name);
    }
}


