int gasSensor = A0;
int airValue;

void setup()
{
  Serial.begin(9600);
}

void loop()
{
  airValue = analogRead(gasSensor);

  Serial.println(airValue);   // send sensor value to Processing

  delay(500);
}