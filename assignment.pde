Object myObjects; 
// here we are calling the class and using a object

void setup()
{
  size(1512, 882);
  pixelDensity(1);
  textAlign(CENTER, CENTER);
  textSize(32);
  // here we are
  myObjects = new Object();

  }


void draw()
{
  background(254, 244, 232);  // Pale background.

// using the object to run a method in the class to draw the shapes
  myObjects.drawshapes();
  
}
