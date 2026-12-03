#ifndef _CONFIG_H_
#define _CONFIG_H_

// game config
#define MASTER_ATTRACT_MENU_TIMEOUT  1000 * 20  // start games while sitting idle in menu for 20 seconds, undefine to disable
#define MASTER_ATTRACT_GAME_TIMEOUT  60000 * 5  // restart after 5 minutes

// se definito, l'audio resta muto quando un gioco viene avviato da solo
// dal master attract (demo automatica senza intervento dell'utente); il
// volume normale riprende non appena l'utente preme un tasto reale (che
// gia' interrompe il master attract). Commentare per sentire l'audio
// anche durante l'attract automatico (comportamento precedente).
#define MASTER_ATTRACT_MUTE_AUDIO

// autofire: la maggior parte degli shoot-em-up spara solo sul fronte di
// salita del pulsante FUOCO (bisogna rilasciare e ripremere per ogni
// colpo, come sull'hardware originale). Se abilitato, tenendo premuto
// FUOCO il segnale viene "pulsato" automaticamente ON/OFF cosi' il gioco
// continua a sparare da solo. Commentare #define per disattivare.
#define AUTOFIRE_ENABLED
#define AUTOFIRE_ON_MS   40   // durata "premuto" di ogni impulso
#define AUTOFIRE_OFF_MS  40   // durata "rilasciato" tra un impulso e l'altro
                              // (40+40ms = 12.5 colpi/sec)

// video config
//#define TFT_SPICLK  40000000    // 40 Mhz. Some displays cope with 80 Mhz
//#define TFT_SPICLK	80000000    // 80 Mhz. Some displays cope with 80 Mhz

// max possible video rate:
// 8*224 pixels = 8*224*16 = 28672 bits
// 2790 char rows per sec at 40Mhz = max 38 fps
//#if TFT_SPICLK < 80000000
//  #define VIDEO_HALF_RATE
//#endif

// x and y offset of 224x288 pixels inside the 240x320 screen
#define TFT_X_OFFSET      8
#define TFT_Y_OFFSET      16

// led config
//#define LED_PIN           18 // pin used for optional WS2812 stripe
#define LED_BRIGHTNESS 	  50 // range 0..255

// audio config
//#define SND_DIFF   	 // set to output differential audio on GPIO25 _and_ inverted on GPIO26
#define SND_LEFT_CHANNEL // Use GPIO 26 for audio
#define MASTER_VOLUME     16  // master volume scaler, default 64 (max), range 1-64

// I2C input device
#if   true
  #define GAMEPAD_INPUT   // When using gamepads such as the Wii Nunchuk/Classic or Adafruit Seesaw
#elif true
  #define NUNCHUCK_INPUT  // When not using the tactical switch
#endif

// Keep Hi-Score using Preferances
//#define ENABLE_HISCORE

// esp32 model config
#define CHEAP_YELLOW_DISPLAY_CONF

#ifdef CHEAP_YELLOW_DISPLAY_CONF
//#define CYD_2432S028R_1USB    // Guition 2432S028R ILI9341 (micro-USB x 1 type)
//#define CYD_2432S028R_2USB    // Guition 2432S028R ST7789  (micro-USB x 1 + USB-C x 1 type)
//#define CYD_JC2432W328_ST7789 // Guition JC2432W328 ST7789 (USB-C x 1 type)
  #define CYD_ELECROW_ILI9341   // Elecrow CrowPanel ESP32 HMI ILI9341V

  #define TFT_CS          15
  #define TFT_DC          2
  #define TFT_RST         -1
  #define TFT_BL_LEVEL    HIGH  // backlight on with low or high signal
  //#define TFT_ILI9341 // define for ili9341, otherwise st7789
  //#define TFT_VFLIP   // define for upside down

  #if defined(CYD_JC2432W328_ST7789) || defined(CYD_ELECROW_ILI9341)
    #define TFT_BL        27
  #else
    #define TFT_BL        21
  #endif

  #if defined(CYD_2432S028R_1USB) || defined(CYD_ELECROW_ILI9341)
    #define TFT_ILI9341
  #else
    #define TFT_ST7789
    #define TFT_VFLIP   // Flip the screen vertically.
  #endif

  #define TFT_MISO 	      12
  #define TFT_MOSI 	      13
  #define TFT_SCLK 	      14
  //#define TFT_MAC  	    0x20  // some CYD need this to rotate properly and have correct colors

  // Pins used for buttons
  #if defined(NUNCHUCK_INPUT) || defined(GAMEPAD_INPUT)
    #if defined(CYD_2432S028R_1USB) || defined(CYD_2432S028R_2USB)
      #define NUNCHUCK_SDA  27    // CN1 connector on ESP32-2432S0r8R
      #define NUNCHUCK_SCL  22    // CN1 connector on ESP32-2432S0r8R
    #elif defined(CYD_JC2432W328_ST7789)
      #define NUNCHUCK_SDA  21    // CN1 connector on JC2432W328R
      #define NUNCHUCK_SCL  22    // CN1 connector on JC2432W328R
    #elif defined(CYD_ELECROW_ILI9341)
      #define NUNCHUCK_SDA  22    // I2C connector on CrowPanel ESP32 HMI
      #define NUNCHUCK_SCL  21    // I2C connector on CrowPanel ESP32 HMI
    #endif
    #define NUNCHUCK_MOVE_THRESHOLD 30 // Dead zone threshold: Slight stick movements are ignored
  #else                           // Set the pins assigned to the connectors based on the board
    // Pins used for buttons
    #define BTN_START_PIN   35
    //#define BTN_COIN_PIN  21   // if this is not defined, then start will act as coin & start
    #define BTN_LEFT_PIN    21
    #define BTN_RIGHT_PIN   22
    #define BTN_DOWN_PIN    16
    #define BTN_UP_PIN      17
    #define BTN_FIRE_PIN    4
    #endif
#endif

#ifndef CHEAP_YELLOW_DISPLAY_CONF
  #ifndef NUNCHUCK_INPUT
    #define TFT_CS        5
    #define TFT_DC        32
    #define TFT_RST       27
    #define TFT_BL        13      // don't set if backlight is hard wired
    #define TFT_BL_LEVEL  HIGH     // backlight on with low or high signal
//  #define TFT_ILI9341             // define for ili9341, otherwise st7789
    #define TFT_VFLIP               // define for upside down

	  #define BTN_START_PIN 22
	  #define BTN_COIN_PIN  21      // if this is not defined, then start will act as coin & start

    #define BTN_LEFT_PIN  33
    #define BTN_RIGHT_PIN 14
    #define BTN_DOWN_PIN  15
    #define BTN_UP_PIN    4
    #define BTN_FIRE_PIN  12
  #else
    #define TFT_CS        5
    #define TFT_DC        4
    #define TFT_RST       22
    #define TFT_BL        15      // don't set if backlight is hard wired
    #define TFT_BL_LEVEL  HIGH    // backlight on with low or high signal
    #define TFT_ILI9341             // define for ili9341, otherwise st7789
//  #define TFT_VFLIP               // define for upside down

//  Pins used for buttons
//  #define BTN_START_PIN 0
//  #define BTN_COIN_PIN  21      // if this is not defined, then start will act as coin & start

    #define NUNCHUCK_SDA  33
    #define NUNCHUCK_SCL  32
    #define NUNCHUCK_MOVE_THRESHOLD 30 // This is the dead-zone for where minor movements on the stick will not be considered valid movements
  #endif
#endif

// video config
#ifndef TFT_SPICLK
  #ifdef  TFT_ILI9341
    #define VIDEO_HALF_RATE
    #define TFT_SPICLK	40000000    // 80 Mhz
  #else
    #define TFT_SPICLK	80000000    // 40 Mhz
  #endif
#endif

#endif // _CONFIG_H_
