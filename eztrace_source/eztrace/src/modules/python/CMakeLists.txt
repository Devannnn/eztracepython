find_package(Python3 COMPONENTS Interpreter Development REQUIRED)
include_directories(${Python3_INCLUDE_DIRS})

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
