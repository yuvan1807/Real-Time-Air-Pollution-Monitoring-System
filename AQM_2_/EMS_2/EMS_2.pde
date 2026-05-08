import processing.serial.*;

Serial myPort;
String data = "";

float temp = 0;
float hum = 0;

// Smooth display values
float displayTemp = 0;
float displayHum = 0;

void setup() {
  size(900, 550);

  println(Serial.list());

  // Put your correct COM port here
  myPort = new Serial(this, "COM8", 9600);
  myPort.bufferUntil('\n');

  smooth();
  textAlign(LEFT, CENTER);
}

void draw() {
  // Smooth animation
  displayTemp = lerp(displayTemp, temp, 0.1);
  displayHum = lerp(displayHum, hum, 0.1);

  background(15, 25, 45);

  fill(255);
  textSize(30);
  text("ENVIRONMENTAL MONITORING DASHBOARD", 160, 40);

  textSize(14);
  fill(180);
  text("Using Arduino + DHT11 Sensor", 340, 75);

  drawCard(70, 120, 330, 180, "TEMPERATURE", nf(displayTemp, 0, 1) + " °C", getTempStatus());
  drawCard(500, 120, 330, 180, "HUMIDITY", nf(displayHum, 0, 1) + " %", getHumStatus());

  fill(255);
  textSize(22);
  text("Temperature Level", 100, 360);

  fill(50);
  rect(100, 390, 700, 30, 15);

  float tempBar = map(displayTemp, 0, 50, 0, 700);
  fill(255, 120, 80);
  rect(100, 390, tempBar, 30, 15);

  fill(255);
  textSize(16);
  text(nf(displayTemp, 0, 1) + " °C", 820, 405);

  fill(255);
  textSize(22);
  text("Humidity Level", 100, 450);

  fill(50);
  rect(100, 480, 700, 30, 15);

  float humBar = map(displayHum, 0, 100, 0, 700);
  fill(80, 170, 255);
  rect(100, 480, humBar, 30, 15);

  fill(255);
  textSize(18);
  text("System Status: LIVE DATA RECEIVING", 290, 530);
}

void drawCard(int x, int y, int w, int h, String heading, String value, String status) {
  fill(0, 80);
  rect(x + 8, y + 8, w, h, 25);

  fill(245);
  rect(x, y, w, h, 25);

  fill(40, 40, 40);
  textSize(22);
  text(heading, x + 30, y + 35);

  fill(20, 90, 160);
  textSize(42);
  text(value, x + 30, y + 95);

  fill(70);
  textSize(20);
  text("Status: " + status, x + 30, y + 145);
}

String getTempStatus() {
  if (displayTemp < 20) {
    return "Cool";
  } else if (displayTemp < 30) {
    return "Normal";
  } else {
    return "Hot";
  }
}

String getHumStatus() {
  if (displayHum < 30) {
    return "Dry Air";
  } else if (displayHum < 70) {
    return "Comfortable";
  } else {
    return "Humid";
  }
}

void serialEvent(Serial myPort) {
  data = myPort.readStringUntil('\n');

  if (data != null) {
    data = trim(data);
    println(data);

    String[] values = split(data, ',');

    if (values.length == 2) {
      temp = float(values[0]);
      hum = float(values[1]);
    }
  }
}
