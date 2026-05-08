import processing.serial.*;

Serial myPort;
int airValue = 0;

int graphX = 0;

void setup()
{
  size(800,500);
  
  println(Serial.list());
  myPort = new Serial(this, Serial.list()[0], 9600);
}

void draw()
{
  background(20);
  
  fill(255);
  textSize(35);
  textAlign(CENTER);
  text("AIR QUALITY DASHBOARD", width/2,50);

  if(myPort.available() > 0)
  {
    String data = myPort.readStringUntil('\n');
    
    if(data != null)
    {
      data = trim(data);
      airValue = int(data);
    }
  }

  textSize(30);

  if(airValue < 200)
  {
    fill(0,255,0);
    text("AIR QUALITY : GOOD", width/2,120);
  }
  else if(airValue < 400)
  {
    fill(255,255,0);
    text("AIR QUALITY : MODERATE", width/2,120);
  }
  else
  {
    fill(255,0,0);
    text("AIR QUALITY : BAD", width/2,120);
  }

  fill(255);
  text("Sensor Value : " + airValue, width/2,170);

  // graph
  stroke(0,200,255);
  line(graphX, height, graphX, height - airValue);

  graphX++;

  if(graphX >= width)
  {
    graphX = 0;
    background(20);
  }
}
