import g4p_controls.*;
PVector center = new PVector(50, 50);
PVector autoLenWid = new PVector(50,50);
float autoRadius = 25;
color autoCol = color(255,255,255);
String autoFont = "arial";
String selectedShape, selectedFont, selectedBanner; 

ArrayList<Shape> allShapes = new ArrayList<Shape>();
ArrayList<Text> allTexts = new ArrayList<Text>();

Shape clickedShape;
Text clickedText;
boolean shapeClicked, textClicked;


////important! every class should have this field so that selecting overlapping elements won't cause confusion
int selectionOrder;

void setup() {
  size(500,500);
  background(0);
  createGUI();
  print(center);
  allTexts.add(new Text("", autoLenWid.x, autoCol, allTexts.size(), autoFont));
}

void draw() {
  noLoop();
  
  background(0);
  if (selectedShape != null) {
    println(allShapes.size());
    textAlign(CENTER, CENTER);
    rectMode(CENTER);
    ellipseMode(CENTER);
    for (Shape s : allShapes){
      print("shape drawn");
      s.drawShape();
    }
    noLoop();
  }
  
  if (allTexts.size() > 0) {
    textAlign(CENTER, CENTER);
    for (Text t : allTexts){
      t.drawMe();
    }
    noLoop();
  }
    
}



boolean mouseAndShapeAreCloseEnough(Shape s) {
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

boolean mouseAndTextAreCloseEnough(Text t) {
  // this is just a quick way to measure distance so it's pretty bad. Humble(I) will make this better
  boolean xCloseEnough = abs(mouseX - t.pos.x) < (t.size)/2 ;
  boolean yCloseEnough = abs(mouseY - t.pos.y) < (t.size)/2 ;
  if (xCloseEnough && yCloseEnough) {
    return true;
  }
  else {
    return false;
  }
}

void mouseClicked() {
  for (Shape s : allShapes) {
    if ( mouseAndShapeAreCloseEnough(s) ) {
      clickedShape = s;
      shapeClicked = true;
      println("shape", s.shapeTag, " has been clicked");
      break;
    }
  }
 for (Text t : allTexts) {
    if ( mouseAndTextAreCloseEnough(t) ) {
      clickedText = t;
      textClicked = true;
      println("text", t.textTag, " has been clicked");
      break;
    }
  }
}

//void mouseClicked() {
//  for (int i = selectionOrder; i > 0; i--) {
//    Shape s = allShapes.get(i);
//    //Text s = allTexts.get(i);
//    //Banners s = allBanners.get(i);
//    if ( s.shapeTag == i && mouseAndElementAreCloseEnough(s) ) {
//      clickedShape = s;
//      shapeClicked = true;
//      updateOrder("Shape", i);
//      println("shape", s.shapeTag, " has been clicked");
//      break;
//    }
    
//    //Text t = allTexts.get(i);
//    //if ( t.textTag = i && mouseAndElementAreCloseEnough(t) ) {
//    //  clickedText = t;
//    //  textClicked = true;
//    //  //updateOrder("Text", i);
//    //  println("text", s.textTag, " has been clicked");
//    //  break;
//    //}
    
//    //Banner b = allShapes.get(i);
//    //if ( b.banerTag = i && mouseAndElementAreCloseEnough(b) ) {
//    //  clickedBanner = b;
//    //  shapeClicked = true;
//    //  //updateOrder("Banner",i);
//    //  println("shape", b.bannerTag, " has been clicked");
//    //  break;    
//    //}
//  }
//}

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
    
  //for (Text t : allTexts) {
  //  if ( t.order > num);
  //    t.order--;
  //  }
    
  //for (Banner b : allBanners) {
  //  if ( b.order > num);
  //    b.order--;
  //  }
    
  //}
//  }
//}

void mouseDragged () {
  for (Shape s : allShapes) {
    if ( mouseAndShapeAreCloseEnough(s) ){
      clickedShape = s;
      shapeClicked = true;
      println("shape", s.shapeTag, " has been dragged");
      clickedShape.pos.x = mouseX;
      clickedShape.pos.y = mouseY;
      redraw();
      break;
    }
  }
  
  for (Text t : allTexts) {
    if ( mouseAndTextAreCloseEnough(t) ){
      clickedText = t;
      textClicked = true;
      println("text", t.textTag, " has been dragged");
      clickedText.pos.x = mouseX;
      clickedText.pos.y = mouseY;
      redraw();
      break;
    }
  }
}

  //void keyPressed() {
  //  if(key == BACKSPACE) {
  //    int L = Text.typing.length();
  //    if (L > 0)
  //      Text.typing = Text.typing.substring(0, L - 1);
  //  }
   
  //  else if(key == CODED) {
  //  //hey
  //  }
   
  //  else
  //    Text.typing = Text.typing + key;
     
  // redraw();
   
  //}
