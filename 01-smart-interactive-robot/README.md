# Smart Interactive Mini Robot for Human Assistance and Elderly Care

**Final-year major project (BEC786), B.E. ECE, RR Institute of Technology (VTU), 2026–27**
Team: **D Akshitha**, KK Ramitha · Guide: Prof. Sudha M S

A low-cost (≈ ₹4,160) four-wheel-drive companion robot for older adults who live alone. It talks with the user, recognises voice commands, tells the time, shows facial expressions and moves around without colliding with furniture or people.

📄 Full report: [`docs/Smart_Robot_Project_Report.pdf`](docs/Smart_Robot_Project_Report.pdf)

---

## Key features

- **Local-first voice control:** the wake word and a fixed set of commands are recognised *on the device* (Espressif ESP-SR WakeNet + MultiNet). Movement, stopping and the time never depend on the internet. Response time is about 1–1.5 s.
- **Cloud AI conversation:** questions outside the command set go to a cloud pipeline (speech-to-text → language model → text-to-speech), with a timeout and a local fallback reply.
- **Reactive obstacle avoidance:** two ultrasonic and two IR sensors are checked first on every loop pass. The robot stops or turns before contact, whatever else it is doing.
- **Person-following** behaviour using the same range sensors.
- **Expressive OLED face:** idle, attentive, happy, thinking and alert expressions.
- **Time and reminders** from a battery-backed real-time clock.
- **Capacitive touch input** using the ESP32-S3's built-in touch pins, with no extra module.
- **Vision companion:** an ESP32-CAM on a separate board linked by UART.

## System architecture

```
                 ┌──────────── Wi-Fi ────────────► Cloud AI (STT → LLM → TTS)
                 │
 INMP441 mic ─I2S─┤
 MAX98357A amp ◄I2S┤
 SSD1306 OLED ◄I2C─┤       ESP32-S3-DevKitC-1-N16R8
 DS3231 RTC ──I2C─┤   (sensing · state machine · voice · cloud client)
 HC-SR04 ×2 ─GPIO─┤
 IR sensor ×2 GPIO┤
 Touch pad ──GPIO─┤
 ESP32-CAM ◄UART─►┤
                 └─ GPIO + PWM ─► L298N ─► 4 × DC motors (differential drive)

 2 × 18650 (series) ─► 5 V buck ─┬─► L298N / motors (direct wiring)
                                 └─► logic rail (breadboard)
```

## Hardware

| Component | Role | Interface |
|---|---|---|
| ESP32-S3-DevKitC-1-N16R8 | Main controller (dual-core 240 MHz, Wi-Fi/BLE, 16 MB flash, 8 MB PSRAM) | — |
| L298N dual H-bridge + 4 DC motors | Differential-drive chassis; direction on IN1–IN4, speed by PWM on ENA/ENB | GPIO + PWM |
| HC-SR04 ultrasonic ×2 | Distance to obstacles / person (d [cm] ≈ t [µs] / 58) | GPIO (ECHO via 1 kΩ / 2 kΩ divider) |
| IR obstacle sensor ×2 | Short-range detection | GPIO |
| SSD1306 OLED | Facial expressions and status | I2C (0x3C) |
| DS3231 RTC | Time for announcements and reminders | I2C (0x68) |
| INMP441 MEMS microphone | Wake word, commands, questions | I2S in |
| MAX98357A amplifier + 3 W speaker | Voice replies | I2S out |
| ESP32-CAM | Camera processing on a companion board | UART |
| 2 × 18650 + 5 V buck converter | Regulated power | — |

## Software architecture

The firmware (Arduino framework on ESP32) is organised in layers:

1. **Driver layer:** I2C, I2S, UART, PWM, sensors and touch.
2. **Perception layer:** filtered distances, ESP-SR wake word and command IDs, touch events.
3. **Behaviour layer:** a state machine with Idle → Listening → Command matched / Thinking → Respond → Idle.
4. **Safety layer:** obstacle check every cycle, which no other behaviour can override, plus timeouts on all network calls.
5. **Cloud layer:** Wi-Fi + HTTPS client for STT, LLM and TTS services.

The drive kinematics, the PID speed controller and the behaviour state chart were modelled in **MATLAB / Simulink / Stateflow** before the firmware was written.

## Engineering decisions

- **5 V → 3.3 V divider** on each ultrasonic ECHO line, because the ESP32-S3 GPIOs are not 5 V tolerant.
- **Motor current kept off the breadboard.** The buck converter feeds the L298N by direct wires; the breadboard rail carries logic only.
- **Conflict-free GPIO map** that avoids the strapping pins (0, 45, 46), the native USB pins (19, 20) and the octal-PSRAM pins (33–37).
- **Camera on a separate board,** because the OV2640 needs about 14 pins and only about 7 were left. A stalled vision task also can never block motor control.

## Limitations and future work

- The drive is open-loop because there are no wheel encoders. The PID work is a simulation study; encoders are the next step.
- Breadboard wiring is a prototype choice. A PCB would make the build robust.
- Open conversation needs Wi-Fi. A user study with older adults is planned future work.
- Planned additions: health sensors, medicine reminders, fall detection, SLAM navigation and a companion mobile app.

> This robot is an assistive prototype, not a medical device.
