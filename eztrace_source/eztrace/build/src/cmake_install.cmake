# Install script for directory: /home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/src

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/install")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/bin" TYPE PROGRAM FILES "/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/eztrace.preload")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  if(EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace" AND
     NOT IS_SYMLINK "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace")
    file(RPATH_CHECK
         FILE "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace"
         RPATH "/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/install/lib:/home/devan/Logiciels/otf2-3.0.3/install/lib")
  endif()
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/bin" TYPE EXECUTABLE FILES "/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/eztrace")
  if(EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace" AND
     NOT IS_SYMLINK "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace")
    file(RPATH_CHANGE
         FILE "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace"
         OLD_RPATH "/home/devan/Logiciels/otf2-3.0.3/install/lib:/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/instrumentation:/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/eztrace-lib:/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/core:"
         NEW_RPATH "/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/install/lib:/home/devan/Logiciels/otf2-3.0.3/install/lib")
    if(CMAKE_INSTALL_DO_STRIP)
      execute_process(COMMAND "/usr/bin/strip" "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace")
    endif()
  endif()
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  if(EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace_avail" AND
     NOT IS_SYMLINK "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace_avail")
    file(RPATH_CHECK
         FILE "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace_avail"
         RPATH "/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/install/lib:/home/devan/Logiciels/otf2-3.0.3/install/lib")
  endif()
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/bin" TYPE EXECUTABLE FILES "/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/eztrace_avail")
  if(EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace_avail" AND
     NOT IS_SYMLINK "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace_avail")
    file(RPATH_CHANGE
         FILE "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace_avail"
         OLD_RPATH "/home/devan/Logiciels/otf2-3.0.3/install/lib:/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/eztrace-lib:/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/core:"
         NEW_RPATH "/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/install/lib:/home/devan/Logiciels/otf2-3.0.3/install/lib")
    if(CMAKE_INSTALL_DO_STRIP)
      execute_process(COMMAND "/usr/bin/strip" "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/bin/eztrace_avail")
    endif()
  endif()
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for each subdirectory.
  include("/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/core/cmake_install.cmake")
  include("/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/instrumentation/cmake_install.cmake")
  include("/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/eztrace-lib/cmake_install.cmake")
  include("/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/modules/cmake_install.cmake")
  include("/home/devan/Bureau/TSP/eztracepython/eztrace_source/eztrace/build/src/plugin_creator/cmake_install.cmake")

endif()

