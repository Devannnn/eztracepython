find_package(Python3 COMPONENTS Interpreter Development REQUIRED)

# Extract major and minor version components
if("${Python3_VERSION}" MATCHES "^([0-9]+)\\.([0-9]+)\\.[0-9]+")
    set(PYTHON_MAJOR_VERSION "${CMAKE_MATCH_1}")
    set(PYTHON_MINOR_VERSION "${CMAKE_MATCH_2}")
else()
    message(FATAL_ERROR "Failed to extract major and minor versions from Python3_VERSION.")
endif()

# Convert major and minor versions into an integer
math(EXPR PYTHON_VERSION_INT "${PYTHON_MAJOR_VERSION} * 100 + ${PYTHON_MINOR_VERSION}")

include_directories(${Python3_INCLUDE_DIRS})

configure_file(eztpy_config.h.in eztpy_config.h @ONLY)

# Full C Tracer library

add_library(eztrace-python-new SHARED
  eztrace_python.c
)

target_link_libraries(eztrace-python-new
  PRIVATE
    dl
    eztrace-core
    eztrace-lib
    eztrace-instrumentation
    ${Python3_LIBRARIES}
)

target_include_directories(eztrace-python-new
  PRIVATE
  ${CMAKE_SOURCE_DIR}/src/core/include/eztrace-core/
  ${CMAKE_CURRENT_BINARY_DIR}
)

# Full C Tracer library with no timers (perf)

add_library(eztrace-python-perf SHARED
  eztrace_python_perf.c
)

target_link_libraries(eztrace-python-perf
  PRIVATE
    dl
    eztrace-core
    eztrace-lib
    eztrace-instrumentation
    ${Python3_LIBRARIES}
)

target_include_directories(eztrace-python-perf
  PRIVATE
  ${CMAKE_SOURCE_DIR}/src/core/include/eztrace-core/
  ${CMAKE_CURRENT_BINARY_DIR}
)

# Python tracer library (for testing)

add_library(eztrace-python SHARED
  python.c
)

target_link_libraries(eztrace-python
  PRIVATE
    dl
    eztrace-core
    eztrace-lib
    eztrace-instrumentation
)

target_include_directories(eztrace-python
  PRIVATE
  ${CMAKE_SOURCE_DIR}/src/core/include/eztrace-core/
)

# Python tracer w/ linked list (for testing)

add_library(eztrace-python-linked-list SHARED
  python_linked_list.c
)

target_link_libraries(eztrace-python-linked-list
  PRIVATE
    dl
    eztrace-core
    eztrace-lib
    eztrace-instrumentation
)

target_include_directories(eztrace-python-linked-list
  PRIVATE
  ${CMAKE_SOURCE_DIR}/src/core/include/eztrace-core/
)


#---------------------------------------------

install(TARGETS eztrace-python-new
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)

install(TARGETS eztrace-python-perf
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)


install(TARGETS eztrace-python
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)

install(TARGETS eztrace-python-linked-list
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)

# Configure and install the Python script
configure_file(tracing.py.in tracing.py @ONLY)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing.py
        DESTINATION ${CMAKE_INSTALL_BINDIR})

# Configure and install testing Python scripts 
configure_file(tracing_test_filtering.py.in tracing_test_filtering.py @ONLY)
configure_file(tracing_test_instrumentation.py.in tracing_test_instrumentation.py @ONLY)
configure_file(tracing_test_calling.py.in tracing_test_calling.py @ONLY)
configure_file(tracing_debug.py.in tracing_debug.py @ONLY)
configure_file(tracing_c.py.in tracing_c.py @ONLY)
configure_file(tracing_timed.py.in tracing_timed.py @ONLY)
configure_file(tracing_c_timed.py.in tracing_c_timed.py @ONLY)
configure_file(tracing_full_c.py.in tracing_full_c.py @ONLY)
configure_file(tracing_full_c_timed.py.in tracing_full_c_timed.py @ONLY)
configure_file(tracing_linked_list.py.in tracing_linked_list.py @ONLY)
configure_file(tracing_full_c_perf.py.in tracing_full_c_perf.py @ONLY)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_test_filtering.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_test_instrumentation.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_test_calling.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_debug.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_c.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_timed.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_c_timed.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_full_c.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_full_c_timed.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_linked_list.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_full_c_perf.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
