import g4p_controls.*;
PVector center = new PVector(50, 50);
PVector autoLenWid = new PVector(50,50);
float autoRadius = 25;
color autoCol = color(255,255,255);
String selectedShape, selectedFont, selectedBanner;

ArrayList<Shape> allShapes = new ArrayList<Shape>();

void setup() {
  size(500,500);
  background(0);
  createGUI();
  print(center);
}

void draw() {
  noLoop();
  if (selectedShape != null) {
    for (Shape s : allShapes){
      s.drawShape();
    }
    noLoop();
    }  
}
