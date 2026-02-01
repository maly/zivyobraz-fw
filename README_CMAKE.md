# ZivyObraz - ESP-IDF with Arduino-esp32 Component

This is a CMake-based ESP-IDF project that uses Arduino-esp32 as a component.

## Prerequisites

1. **ESP-IDF v5.x** - Install from https://docs.espressif.com/projects/esp-idf/en/latest/esp32/get-started/index.html
2. **Arduino-esp32** - Installed via ESP-IDF component manager or manually

## Installation

### Option 1: Using esp-idf-v5.x with Arduino-esp32 component

```bash
# Clone Arduino-esp32 into components directory
cd components
git clone https://github.com/espressif/arduino-esp32.git
cd arduino-esp32
git submodule update --init --recursive
```

### Option 2: Using IDF Component Manager

Add to `main/idf_component.yml`:
```yaml
dependencies:
  espressif/arduino-esp32:
    version: "^3.0"
    override_path: "${IDF_PATH}/../components/arduino-esp32"
```

## Building

```bash
# Set up the build environment
idf.py set-target esp32  # or esp32s3, esp32c3
idf.py build
```

## Configuration

Edit `sdkconfig` to customize:
- Target chip (ESP32, ESP32-S3, ESP32-C3)
- Flash size
- Partition table
- WiFi settings
- Log levels

## Project Structure

```
├── CMakeLists.txt           # Main project CMake file
├── partitions.csv           # Partition table
├── sdkconfig               # ESP-IDF configuration
├── main/
│   ├── CMakeLists.txt      # Main component CMake file
│   ├── component.mk        # Component makefile
│   ├── main.cpp            # Main application
│   ├── *.cpp, *.h          # Source files
│   └── fonts/              # Font headers
└── lib/                    # External libraries (for PlatformIO compatibility)
```

## Board Configuration

Define your board type using CMake build flags:
```bash
idf.py build -D BOARD_TYPE=ESPink_V3
```

Available boards:
- ESPink_V2 - LáskaKit ESPInk 2.x, ESP32-WROOM-32
- ESPink_V3 - LáskaKit ESPInk 3.0-3.4, ESP32-S3
- ES3ink - Board from dronecz
- MakerBadge_revB/D
- CROWPANEL_ESP32S3_*
- SEEEDSTUDIO_XIAO_*
- And more...

## Display Configuration

Define display type and color capability using build flags:
```bash
idf.py build -D DISPLAY_TYPE=GDEW0154T8 -D COLOR_TYPE=BW
```

## Libraries Included

The following Arduino libraries are integrated:
- GxEPD2 - ePaper display library
- ArduinoJson - JSON parsing
- WiFiManager - WiFi configuration portal
- Improv WiFi Library - WiFi provisioning
- Adafruit GFX - Graphics library
- Adafruit SHT4x - Temperature/humidity sensor
- Adafruit BME280 - Environmental sensor
- SparkFun SCD4x - CO2 sensor
- Sensirion STCC4 - CO2 sensor
- pngle - PNG decoder
- QRCodeGenerator - QR code generation
