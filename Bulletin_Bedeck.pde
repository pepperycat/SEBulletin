import g4p_controls.*;
PVector center = new PVector(50, 50);
PVector autoLenWid = new PVector(50,50);
float autoRadius = 25;
color autoCol = color(255,255,255);
String selectedShape, selectedFont, selectedBanner; 

ArrayList<Shape> allShapes = new ArrayList<Shape>();
Shape clickedShape;
boolean shapeClicked;


////important! every class should have this field so that selecting overlapping elements won't cause confusion
int selectionOrder;

void setup() {
  size(500,500);
  background(0);
  createGUI();
  print(center);
}

void draw() {
  noLoop();
  
  if (selectedShape != null) {
    println(allShapes.size());
    background(0);
    rectMode(CENTER);
    ellipseMode(CENTER);
    for (Shape s : allShapes){
      s.drawShape();
    }
    noLoop();
  }
}



boolean mouseAndElementAreCloseEnough(Shape s) {
  // this is just a quick way to measure distance so it's pretty bad. Humble(I) will make this better
  boolean xCloseEnough = abs(mouseX - s.pos.x) < (s.size)/2 ;
  boolean yCloseEnough = abs(mouseY - s.pos.y) < (s.size)/2 ;
  if (xCloseEnough && yCloseEnough) {
    return true;
  }
  else {
    return false;
  }
}

//void mouseClicked() {
//  for (Shape s : allShapes) {
//    if ( mouseAndElementAreCloseEnough(s) ) {
//      clickedShape = s;
//      shapeClicked = true;
//      println("shape", s.shapeTag, " has been clicked");
//      break;
//    }
//  }
//}

void mouseClicked() {
  for (int i = selectionOrder; i > 0; i--) {
    Shape s = allShapes.get(i);
    //Text s = allTexts.get(i);
    //Banners s = allBanners.get(i);
    if ( s.shapeTag == i && mouseAndElementAreCloseEnough(s) ) {
      clickedShape = s;
      shapeClicked = true;
      //updateOrder("Shape", i);
      println("shape", s.shapeTag, " has been clicked");
      break;
    }
    
    //Text t = allTexts.get(i);
    //if ( t.textTag = i && mouseAndElementAreCloseEnough(t) ) {
    //  clickedText = t;
    //  textClicked = true;
    //  //updateOrder("Text", i);
    //  println("text", s.textTag, " has been clicked");
    //  break;
    //}
    
    //Banner b = allShapes.get(i);
    //if ( b.banerTag = i && mouseAndElementAreCloseEnough(b) ) {
    //  clickedBanner = b;
    //  shapeClicked = true;
    //  //updateOrder("Banner",i);
    //  println("shape", b.bannerTag, " has been clicked");
    //  break;    
    //}
  }
}

////go into allShapes -> change selectionNum of clickedShape to selectionorder.Size->  ->
////in a for loop, for every item after the clickedShape, 
////if a class's object's order is the same as increment, make it one less
//void updateOrder(String ElementType, int num) {
//  if ( ElementType.equals("Shape") ) {
//    clickedShape.order = selectionOrder;
//  for (Shape s : allShapes) {
//    if ( s.order > num);
//      s.order--;
//    }
    
//  //for (Text t : allTexts) {
//  //  if ( t.order > num);
//  //    t.order--;
//  //  }
    
//  //for (Banner b : allBanners) {
//  //  if ( b.order > num);
//  //    b.order--;
//  //  }
    
//  //}
  
//}

void mouseDragged () {
  for (Shape s : allShapes) {
    if ( mouseAndElementAreCloseEnough(s) ){
      clickedShape = s;
      shapeClicked = true;
      println("shape", s.shapeTag, " has been dragged");
      break;
    }
  }
  clickedShape.pos.x = mouseX;
  clickedShape.pos.y = mouseY;
  redraw();
}

