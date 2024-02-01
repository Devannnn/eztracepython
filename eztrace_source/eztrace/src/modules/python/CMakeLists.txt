find_package(Python3 COMPONENTS Interpreter Development REQUIRED)
include_directories(${Python3_INCLUDE_DIRS})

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

add_library(eztrace-python SHARED
  eztrace_python.c
)

target_link_libraries(eztrace-python
  PRIVATE
    dl
    eztrace-core
    eztrace-lib
    eztrace-instrumentation
    ${Python3_LIBRARIES}
)

target_include_directories(eztrace-python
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
configure_file(tracing_c_batch.py.in tracing_c_batch.py @ONLY)
configure_file(tracing_timed.py.in tracing_timed.py @ONLY)
configure_file(tracing_c_timed.py.in tracing_c_timed.py @ONLY)
configure_file(tracing_batch_processing.py.in tracing_batch_processing.py @ONLY)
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
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_c_batch.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_timed.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_c_timed.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing_batch_processing.py
      DESTINATION ${CMAKE_INSTALL_BINDIR})
