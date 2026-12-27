# Arduino Ultrasonic Radar

## Overview
A beginner-friendly ultrasonic radar prototype built using Arduino Uno, an HC-SR04 ultrasonic sensor, and a servo motor.

The servo rotates the ultrasonic sensor across a 180° range, measuring the distance of nearby objects. The collected data is transmitted to a computer and displayed using a radar-style visualization created in Processing.

## Components Used
- Arduino Uno
- HC-SR04 Ultrasonic Sensor
- Servo Motor
- Breadboard
- Jumper Wires

## Working Principle
1. The servo rotates the ultrasonic sensor from 0° to 180°.
2. The HC-SR04 measures the distance of objects using ultrasonic waves.
3. Arduino processes the distance readings.
4. Data is transmitted through serial communication.
5. Processing displays the readings as a radar visualization.

## Software Used
- Arduino IDE
- Processing 4

## Project Structure
- `Arduino_Code/` – Arduino source code.
- `Processing_Code/` – Processing visualization code.
- `Images/` – Project photographs and screenshots.

## Learning Outcomes
- Arduino programming
- Ultrasonic sensor interfacing
- Servo motor control
- Serial communication
- Basic data visualization using Processing

## Project Status
Working prototype completed. Further improvements can be added.

## Author
An electronics and telecommunication engineering student exploring embedded systems and hardware-based projects.
