//====================================================================================
//
//====================================================================================
#ifndef _GAMEPAD_HPP_
#define _GAMEPAD_HPP_

//------------------------------------------------------------------------------------
// Standard Libraries
//------------------------------------------------------------------------------------
#include <Wire.h>

//------------------------------------------------------------------------------------
// Additional Libraries - each one of these will need to be installed.
//------------------------------------------------------------------------------------
// Library for the Wii controller. It can be installed from the library manager.
// https://github.com/dmadison/NintendoExtensionCtrl
#include <NintendoExtensionCtrl.h>

static Nunchuk nchuk;               // sizeof(Nunchuk) = 40
static ClassicController classic;   // sizeof(ClassicController) = 44

//------------------------------------------------------------------------------------
// Controller type
//------------------------------------------------------------------------------------
typedef enum {
  TYPE_CLASSIC = 0,   // Wii classic controller
  TYPE_NUNCHUK = 1,   // Wii nunchuk controller
  TYPE_SEESAW  = 2,   // Adafruit Mini I2C STEMMA QT Gamepad with seesaw
  TYPE_UNKNOWN = -1,
} ControllerType_t;

static ControllerType_t controller_type;
static ControllerType_t checkController(void) {
  const uint8_t i2cAddress[] = {
    0x01, // Wii classic controller (0x01...0x07, 0x52, 0x78...0x7E)
    0x52, // Wii nunchuk controller
    0x50, // Adafruit Mini I2C STEMMA QT Gamepad with seesaw
  };
  for (int i = 0; i < sizeof(i2cAddress) / sizeof(i2cAddress[0]); i++) {
    Wire.beginTransmission(i2cAddress[i]);
    if (Wire.endTransmission() == 0) {
      return (ControllerType_t)i;
    }
  }
  return TYPE_UNKNOWN;
}

//------------------------------------------------------------------------------------
//
//------------------------------------------------------------------------------------
bool GamepadSetup() {

  Wire.begin(NUNCHUCK_SDA, NUNCHUCK_SCL);

#ifdef  LIB_SEESAW_H
  Wire.setClock(400000);
#endif

  switch((int)(controller_type = checkController())) {

    case (int)TYPE_CLASSIC:
    	classic.begin();

      while (!classic.connect()) {
        Serial.println("Classic Controller not detected!");
        delay(1000);
      }
      return true;

    case (int)TYPE_NUNCHUK:
      while (!nchuk.connect()) {
        Serial.println("ERROR: Nunchuk connection failed.");
        delay(1000);
      }
      return true;
  }

  controller_type = TYPE_UNKNOWN;
  return false;
}

//------------------------------------------------------------------------------------
//
//------------------------------------------------------------------------------------
unsigned char GamepadGetInput() {
  int joyX, joyY;

  switch((int)controller_type) {

    case (int)TYPE_CLASSIC:
      if (!classic.update()) {
        Serial.println("Controller disconnected!");
        return 0;
      }

      joyX = classic.leftJoyX();
      joyY = classic.leftJoyY();

      return ((joyX < 127 - NUNCHUCK_MOVE_THRESHOLD) ? BUTTON_LEFT  : 0) |
             ((joyX > 127 + NUNCHUCK_MOVE_THRESHOLD) ? BUTTON_RIGHT : 0) |
             ((joyY > 127 + NUNCHUCK_MOVE_THRESHOLD) ? BUTTON_UP    : 0) |
             ((joyY < 127 - NUNCHUCK_MOVE_THRESHOLD) ? BUTTON_DOWN  : 0) |
             (classic.buttonA()    ? BUTTON_FIRE  : 0) |
             (classic.buttonB()    ? BUTTON_START : 0) |
             (classic.buttonR()    ? BUTTON_FIRE  : 0) |
             (classic.buttonL()    ? BUTTON_COIN  : 0) |
             (classic.buttonY()    ? BUTTON_COIN  : 0) |
             (classic.buttonX()    ? BUTTON_UP    : 0) |
             (classic.dpadUp()     ? BUTTON_UP    : 0) |
             (classic.dpadDown()   ? BUTTON_DOWN  : 0) |
             (classic.dpadLeft()   ? BUTTON_LEFT  : 0) |
             (classic.dpadRight()  ? BUTTON_RIGHT : 0) |
             (classic.buttonPlus() ? BUTTON_EXTRA : 0) ;

    case (int)TYPE_NUNCHUK:
      if (!nchuk.update()) {  // Get new data from the controller
        Serial.println("Nunchuck disconnected!");
        return 0;
      }

      // Read a joystick axis (0-255, X and Y)
      // Roughly 127 will be the axis centered
      joyX = nchuk.joyX();
      joyY = nchuk.joyY();

      return ((joyX < 127 - NUNCHUCK_MOVE_THRESHOLD) ? BUTTON_LEFT  : 0) |  // Move Left
             ((joyX > 127 + NUNCHUCK_MOVE_THRESHOLD) ? BUTTON_RIGHT : 0) |  // Move Right
             ((joyY > 127 + NUNCHUCK_MOVE_THRESHOLD) ? BUTTON_UP    : 0) |  // Move Up
             ((joyY < 127 - NUNCHUCK_MOVE_THRESHOLD) ? BUTTON_DOWN  : 0) |  // Move Down
             (nchuk.buttonZ() ? BUTTON_FIRE : 0) | (nchuk.buttonC() ? BUTTON_EXTRA : 0);
  }

  return 0;
}

#endif //_GAMEPAD_HPP_