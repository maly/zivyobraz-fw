# Component.mk for ZivyObraz main component
# This file is used by the legacy make build system

# Add font directories to include path
CXXFLAGS += -I$(COMPONENT_PATH)/fonts

# Define firmware version
CXXFLAGS += -DFIRMWARE_VERSION=\"3.0\"
