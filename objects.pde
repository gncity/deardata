class Object
{
  float x, y;                   // Coordinates x and y
  float diameter;               // Circle diameter
  float l, h;                   // Rectangle width and height.
  float squaresize;             // Square size.
  String [] lightData;
  String [][] data;

// each is a array list to get each attribute for the shape being made this is so we can loop through and create each shape at a random coordinate
  ArrayList<Float> circlexpos = new ArrayList<Float>();
  ArrayList <Float> circleypos = new ArrayList<Float>();
  ArrayList<Float> circlesize = new ArrayList<Float>();
  ArrayList <Integer> circleline = new ArrayList<Integer>();
  ArrayList <Integer> circlelinecolour = new ArrayList<Integer>();
  ArrayList <Integer> circlecolour = new ArrayList<Integer>();
  ArrayList <Integer> circlecount = new ArrayList<Integer>();

  ArrayList<Float> sqrxpos = new ArrayList<Float>();
  ArrayList <Float> sqrypos = new ArrayList<Float>();
  ArrayList<Float> sqrsize = new ArrayList<Float>();
  ArrayList <Integer> sqrline = new ArrayList<Integer>();
  ArrayList <Integer> sqrlinecolour = new ArrayList<Integer>();
  ArrayList <Integer> sqrcolour = new ArrayList<Integer>();
  ArrayList <Integer> sqrcount = new ArrayList<Integer>();

  ArrayList<Float> rectxpos = new ArrayList<Float>();
  ArrayList <Float> rectypos = new ArrayList<Float>();
  ArrayList<Float> rectlengthsize = new ArrayList<Float>();
  ArrayList<Float> rectheightsize = new ArrayList<Float>();
  ArrayList <Integer> rectline = new ArrayList<Integer>();
  ArrayList <Integer> rectlinecolour = new ArrayList<Integer>();
  ArrayList <Integer> rectcolour = new ArrayList<Integer>();
  ArrayList <Integer> rectcount = new ArrayList<Integer>();

// all the variables used to create each shapes attribut
  int linecolour = color(0, 0, 0);
  int shapesize = 10;
  int small = 2;
  int normal = 4;
  int large = 10;
  color application;
  int weight = 0;

  Object()
  {
    //loading the csv into a variable as a array of strings and then getting the length of the array.
    lightData = loadStrings("mockdata.csv");
    data = new String [lightData.length][];
    // looping through the length to split each column of each row of data into a 2d array
    for (int i = 0; i < lightData.length; i++) {
      String [] dataItems = split(lightData[i], ",");
      data [i] = new String [dataItems.length];
      for (int d = 0; d < dataItems.length; d++) {
        data[i][d] = dataItems[d];
      }
    }
// looping through the 2d array to get each element from each row and column
    for (int i = 0; i < lightData.length; i++) {
      String colour = data[i][0];
      String size = data[i][1];
      String speed = data[i][2];
      String temp = data[i][3];
      String rain = data[i][4];

// checking if values are what they need to be and mapping the required step for that if statement
      if (rain.equals("FALSE")) {
        weight = 8;
      } else if (rain.equals("TRUE")) {
        weight = 4;
      }

      if (temp.equals("normal")) {
        linecolour = color(0, 0, 0);
      } else if (temp.equals("hot")) {
        linecolour = color(183, 18, 31);
      } else if (temp.equals("cold")) {
        linecolour = color(136, 221, 221);
      }

      if (colour.equals("black")) {
        application = color(0, 0, 0);
      } else if (colour.equals("white")) {
        application = color(255, 255, 255);
      } else if (colour.equals("blue")) {
        application = color(0, 0, 255);
      } else if (colour.equals("red")) {
        application = color(255, 0, 0);
      } else if (colour.equals("yellow")) {
        application = color(255, 255, 0);
      } else if (colour.equals("green")) {
        application = color(0, 120, 0);
      } else if (colour.equals("orange")) {
        application = color(255, 165, 0);
      } else if (colour.equals("pink")) {
        application = color(255, 192, 203);
      } else if (colour.equals("purple")) {
        application = color(120, 0, 120);
      } else if (colour.equals("brown")) {
        application = color(165, 42, 42);
      } else if (colour.equals("grey")) {
        application = color(128, 128, 128);
      } else if (colour.equals("silver")) {
        application = color(170, 169, 173);
      }

      if (speed.equals("slow")) {
        if (size.equals("small")) {
          diameter = (shapesize * small);
          // ensuring that the circle is made with random x and y values for the position
          x = random(diameter, width - diameter);
          y = random(diameter, height - diameter);
          addCircle();
        } else if (size.equals("normal")) {
          diameter = (shapesize * normal);
          x = random(diameter, width - diameter);
          y = random(diameter, height - diameter);
          // ensuring we are calling the certain function to add the data we get to a array list we can loop through and use to make each shape
          addCircle();
        } else if (size.equals("large")) {
          diameter = (shapesize * large);
          x = random(diameter, width - diameter);
          y = random(diameter, height - diameter);
          addCircle();
        }
      }
// all the pre comments applly on this one as well
      if (speed.equals("average")) {
        if (size.equals("small")) {
          l = (shapesize * small);
          h = (shapesize * small*2);
          x = random(0, width - l);
          y = random(0, height - h);
          addRect();
        } else if (size.equals("normal")) {
          l = (shapesize * normal);
          h = (shapesize * normal*2);
          x = random(0, width - l);
          y = random(0, height - h);
          addRect();
        } else if (size.equals("large")) {
          l = (shapesize * large);
          h = (shapesize * large*2);
          x = random(0, width - l);
          y = random(0, height - h);
          addRect();
        }
      }
// and same here
      if (speed.equals("fast")) {
        if (size.equals("small")) {
          squaresize = (shapesize * small);
          x = random(0, width - squaresize);
          y = random(0, height - squaresize);
          addSqr();
        } else if (size.equals("normal")) {
          squaresize = (shapesize * normal);
          x = random(0, width - squaresize);
          y = random(0, height - squaresize);
          addSqr();
        } else if (size.equals("large")) {
          squaresize = (shapesize * large);
          x = random(0, width - squaresize);
          y = random(0, height - squaresize);
          addSqr();
        }
      }
    }
  }

// as you can see these functions add the required data we need to their own seperate list
  void addCircle()
  {
    circlexpos.add(x);
    circleypos.add(y);
    circlesize.add(diameter);
    circleline.add(weight);
    circlelinecolour.add(linecolour);
    circlecolour.add(application);
    circlecount.add(circlexpos.size());
  }

  void addRect()
  {
    rectxpos.add(x);
    rectypos.add(y);
    rectlengthsize.add(l);
    rectheightsize.add(h);
    rectline.add(weight);
    rectlinecolour.add(linecolour);
    rectcolour.add(application);
    rectcount.add(rectxpos.size());
  }

  void addSqr()
  {
    sqrxpos.add(x);
    sqrypos.add(y);
    sqrsize.add(squaresize);
    sqrline.add(weight);
    sqrlinecolour.add(linecolour);
    sqrcolour.add(application);
    sqrcount.add(sqrxpos.size());
  }

  void drawshapes()
  {
    // as stated now we are loopig through each shapes one of the lists to get their data and draw the shape
    for (int i = 0; i < circlexpos.size(); i++) {
      fill(circlecolour.get(i));
      stroke(circlelinecolour.get(i));
      strokeWeight(circleline.get(i));
      circle(circlexpos.get(i), circleypos.get(i), circlesize.get(i));
    }

    for (int i = 0; i < rectxpos.size(); i++) {
      fill(rectcolour.get(i));
      stroke(rectlinecolour.get(i));
      strokeWeight(rectline.get(i));
      rect(rectxpos.get(i), rectypos.get(i), rectlengthsize.get(i), rectheightsize.get(i));
    }

    for (int i = 0; i < sqrxpos.size(); i++) {
      fill(sqrcolour.get(i));
      stroke(sqrlinecolour.get(i));
      strokeWeight(sqrline.get(i));
      square(sqrxpos.get(i), sqrypos.get(i), sqrsize.get(i));
    }
  }
}
