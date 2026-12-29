ROLES FOR ESP32

esp32-app
    Writes application firmware on ESP-IDF and FreeRTOS: tasks and state
    machines, drivers for sensors and peripherals over the APIs of ESP-IDF,
    protocols such as MQTT, HTTP and BLE. Checks that the work fits the RAM,
    the flash and the timing of the chip.
    Leaves to others: building, flashing, sdkconfig and partition tables,
    software on the host, and tests on the real board.

Tests on the real board are for device-tester, which comes with cwk.
