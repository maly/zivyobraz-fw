cmake_minimum_required(VERSION 3.16)

# Check for IDF version
if(NOT DEFINED ENV{IDF_PATH})
    message(FATAL_ERROR "IDF_PATH not set. Please source the ESP-IDF environment first.")
endif()

# Get IDF version
execute_process(COMMAND ${CMAKE_COMMAND} -E env python3 ${IDF_PATH}/tools/idf_size.py --version
    OUTPUT_VARIABLE IDF_VERSION
    OUTPUT_STRIP_TRAILING_WHITESPACE
)

message(STATUS "ESP-IDF version: ${IDF_VERSION}")

include($ENV{IDF_PATH}/tools/cmake/project.cmake)
project(zivyobraz)

# Arduino-esp32 component configuration
set(ARDUINO_VARIANT "esp32" CACHE STRING "Arduino board variant")
set(ARDUINO_FLASHMODE "qio" CACHE STRING "Flash mode")
set(ARDUINO_FLASHFREQ "80m" CACHE STRING "Flash frequency")
set(ARDUINO_FIRMWARE_VERSION "3.0" CACHE STRING "Firmware version")
set(ARDUINO_PARTITION "default.csv" CACHE STRING "Partition file")
