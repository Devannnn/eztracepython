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

#---------------------------------------------

install(TARGETS eztrace-python
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)

# Configure the Python script
configure_file(tracing.py.in tracing.py @ONLY)

# Install the Python script
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/tracing.py
        DESTINATION ${CMAKE_INSTALL_BINDIR})