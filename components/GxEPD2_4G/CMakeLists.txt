cmake_minimum_required(VERSION 3.5)

idf_component_register(
    SRCS "src/GxEPD2_4G.h"
                       "src/GxEPD2_4G.cpp"
                       "src/GxEPD2_4G_4G.h"
                       "src/GxEPD2_4G_BW.h"
                       "src/GxEPD2_4G_EPD.h"
                       "src/GxEPD2_4G_EPD.cpp"
                       "src/GxEPD2_4G_GFX.h"
    INCLUDE_DIRS "src"
    PRIV_REQUIRES
        arduino
        Adafruit_GFX
)

project(GxEPD2_4G)
