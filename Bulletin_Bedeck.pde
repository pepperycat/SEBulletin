import g4p_controls.*;
PVector center = new PVector(50, 50);
PVector autoLenWid = new PVector(50,50);
float autoRadius = 25;
color autoCol = color(255,255,255);
String selectedShape, selectedFont, selectedBanner; 

ArrayList<Shape> allShapes = new ArrayList<Shape>();
Shape clickedShape;
boolean shapeClicked;

void setup() {
  size(500,500);
  background(0);
  createGUI();
  print(center);
}

void draw() {
  noLoop();
  
  if (selectedShape != null) {
    background(0);
    rectMode(CENTER);
    ellipseMode(CENTER);
    for (Shape s : allShapes){
      s.drawShape();
    }
    noLoop();
  }
}

void mouseClicked() {
  for (Shape s : allShapes) {
    // this is just a quick way to measure distance so it's pretty bad. Humble(I) will make this better
    boolean xCloseEnough = abs(mouseX - s.pos.x) < (s.lengthNum + s.widthNum)/4 ;
    boolean yCloseEnough = abs(mouseY - s.pos.y) < (s.lengthNum + s.widthNum)/4 ;
    if (xCloseEnough && yCloseEnough) {
      clickedShape = s;
      shapeClicked = true;
      println("shape", s.shapeTag, " has been clicked");
    }
  }
}
