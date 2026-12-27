#include <Servo.h>

Servo myServo;
#define TRIG 6
#define ECHO 7

long duration;
float distance;
float angle;

void setup() {
  myServo.attach(8);
  Serial.begin(9600);

  pinMode(TRIG, OUTPUT);
  pinMode(ECHO, INPUT);
}

void loop() {
  // Move from 0° to 180°
  for (int angle = 0; angle <= 180; angle++) {
    myServo.write(angle);
    digitalWrite(TRIG, LOW);
  delayMicroseconds(2);

  digitalWrite(TRIG, HIGH);
  delayMicroseconds(10);
  digitalWrite(TRIG, LOW);

  duration = pulseIn(ECHO, HIGH, 30000);

  Serial.print(angle);
Serial.print(",");

if (duration == 0) {
  Serial.println(-1);
}
else {
  distance = duration * 0.0343 / 2;
  Serial.println(distance);
}
  delay(200);
    delay(20);
  }
  
  // Move from 180° back to 0°
  for (int angle = 180; angle >= 0; angle--) {
    myServo.write(angle);
    digitalWrite(TRIG, LOW);
  delayMicroseconds(2);

  digitalWrite(TRIG, HIGH);
  delayMicroseconds(10);
  digitalWrite(TRIG, LOW);

  duration = pulseIn(ECHO, HIGH, 30000);

  Serial.print(angle);
Serial.print(",");

if (duration == 0) {
  Serial.println(-1);
}
else {
  distance = duration * 0.0343 / 2;
  Serial.println(distance);
}
  delay(200);

    delay(20);
  }
  

}
