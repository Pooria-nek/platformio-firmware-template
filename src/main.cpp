#include <Arduino.h>

// Firmware version (keep in sync with releases)
#define FW_VERSION "0.1.0"

void setup() {
  Serial.begin(115200);
  delay(1000);

  Serial.println();
  Serial.println("PlatformIO Firmware Template");
  Serial.printf("Version: %s\n", FW_VERSION);
  Serial.println("Ready.");
}

void loop() {
  static uint32_t last = 0;
  if (millis() - last >= 5000) {
    last = millis();
    Serial.printf("[%lu] heartbeat\n", millis());
  }
}
