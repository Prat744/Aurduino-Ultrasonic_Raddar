import processing.serial.*;

Serial myPort;

float currentAngle = 90;
float[] distances = new float[181];

float maxRange = 200;
boolean objectClose = false;

void setup() {
  fullScreen();

  // Clear distance readings
  for (int i = 0; i < 181; i++) {
    distances[i] = -1;
  }

  println(Serial.list());

  // Change COM5 if Arduino uses another port
  myPort = new Serial(this, "COM5", 9600);
  myPort.bufferUntil('\n');
}

void draw() {
  background(0);

  float cx = width / 2;
  float cy = height - 50;
  float maxR = 450;

  // Radar grid
  stroke(0, 180, 70);
  strokeWeight(1);
  noFill();

  for (int d = 50; d <= 200; d += 50) {
    float r = map(d, 0, maxRange, 0, maxR);
    arc(cx, cy, r * 2, r * 2, PI, TWO_PI);
  }

  // Angle lines
  for (int a = 0; a <= 180; a += 30) {
    float x = cx + cos(radians(a)) * maxR;
    float y = cy - sin(radians(a)) * maxR;

    line(cx, cy, x, y);
    fill(0, 255, 100);
    text(a + "°", x - 15, y - 10);
  }

  // Plot detected objects
  for (int a = 0; a <= 180; a++) {
    float d = distances[a];

    if (d > 0 && d <= maxRange) {
      float r = map(d, 0, maxRange, 0, maxR);

      float x = cx + cos(radians(a)) * r;
      float y = cy - sin(radians(a)) * r;

      noStroke();
      fill(255, 50, 50);
      circle(x, y, 9);
    }
  }

  // Current servo scanning line
  stroke(0, 255, 100);
  strokeWeight(2);

  float sx = cx + cos(radians(currentAngle)) * maxR;
  float sy = cy - sin(radians(currentAngle)) * maxR;

  line(cx, cy, sx, sy);

  fill(0, 255, 100);
  textSize(20);
  text("ULTRASONIC RADAR", 30, 40);
  text("Angle: " + int(currentAngle) + "°", 30, 75);
  if (objectClose) {
  fill(255, 0, 0);
  textSize(24);
  text("WARNING: OBJECT WITHIN 30 CM!", 30, 115);
}
else {
  fill(0, 255, 100);
  textSize(18);
  text("AREA CLEAR", 30, 115);
}
}

void serialEvent(Serial p) {
  String data = p.readStringUntil('\n');

  if (data != null) {
    data = trim(data);

    String[] values = split(data, ',');

    if (values.length == 2) {
      int angle = int(values[0]);
      float distance = float(values[1]);

      if (angle >= 0 && angle <= 180) {
       currentAngle = angle;
distances[angle] = distance;

if (distance > 0 && distance <= 30) {
  objectClose = true;
}
else {
  objectClose = false;
}
      }
    }
  }
}
