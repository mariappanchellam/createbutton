# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appcreatingbutton_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appcreatingbutton_autogen.dir\\ParseCache.txt"
  "appcreatingbutton_autogen"
  )
endif()
