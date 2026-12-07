import g4p_controls.*;
int xBoard = 500;                           // size of bulletin board
int yBoard = 500;                           // size of bulletin board
PVector shapeCenter = new PVector(50, 50);  // where the shapes spawn
PVector imageCenter = new PVector(130, 50); // where the images spawn
PVector autoLenWid = new PVector(50,50);    // initial shape size
float autoRadius = 25;                      // initial circle radius
float autoSize = 10;
color backgroundCol = color(167,230,230);   // initial background colour
color white = color(255);                   // initial shape colour
color black = color(0);                     // initial text colour
String autoFont = "arial";                  // initial text font
String selectedShape, selectedFont, selectedBanner;   //option selected in drop-down list
int selectedImage;   //I forgot our lesson on importing data files so this gon' have to be an int for now. unless y'all know how to fix

ArrayList<PImage> initialImages = new ArrayList<PImage>(); //all images as in the files

ArrayList<Image> allImages = new ArrayList<Image>();    //all image class objects
ArrayList<Shape> allShapes = new ArrayList<Shape>();    //all shape class objects
ArrayList<Text> allTexts = new ArrayList<Text>();       //all text class objects
Banner dasBanner = new Banner (white, autoSize, "not selected"); //Make one banner

Shape clickedShape;   //the shape that is being edited
Text clickedText;     //the text that is being edited
Image clickedImage;   //the image that is being edited

// if a(n) shape/text/image/background has been clicked
boolean shapeClicked, textClicked, imageClicked, backgroundClicked;
boolean elementBeingDragged; //if a(n) shape/text/image/ is being dragged

////important! every class should have this field so that selecting overlapping elements won't cause confusion
int selectionOrder; //I'll probably change the name of this to "numLayers" - Humble



void setup() {
  size(500, 500);
  background(backgroundCol);
  createGUI();
  
  //tldr: Loads all the images and makes them useable
  //grabs all files from "Mr.Schattman Photos" folder and puts it into a File list.
  //Then, checks if the files are compatible with processing and dumps them into
  // the initalImages arrayList to store all the files.
  File imageFolder = new File(dataPath("Mr.Schattman Photos"));
  File[] images = imageFolder.listFiles();
  if (images != null) {
    for (File f : images) {
      if (f.isFile()) {
        String name = f.getName().toLowerCase();
        if (name.endsWith(".jpg") || name.endsWith(".jpeg") || name.endsWith(".png") || name.endsWith(".gif")) {
          initialImages.add(loadImage("Mr.Schattman Photos/" + f.getName()));
        }
      }
    }
  }

  //Adds a Text with no characters so it's invisible + it is the first thing being edited
  allTexts.add(new Text(0 ,"", autoLenWid.x, black, allTexts.size(), autoFont));
  clickedText = allTexts.get(0);
  textClicked = true;

}



void draw() {
  noLoop(); //we do not have animations so no need to always draw
  background(backgroundCol);
  rectMode(CORNERS);                   //for the top rectangle
  fill(255,232, 200);                  //top rectangle color
  rect(0, 0, xBoard, 100);             //top rectangle
  
  //if there are shapes to draw, draw all shapes
  if (selectedShape != null) {
    rectMode(CENTER);                  //rectangle center is at parameter coordinates
    ellipseMode(CENTER);               //oval's center is parameter coordinates
    for (Shape s : allShapes){
      s.drawShape();
    }
  }
  
  //draw all Texts
  if (allTexts.size() >= 0) {
    textAlign(CENTER, CENTER);         //Text center is at parameter coordinates
    for (Text t : allTexts){
      t.drawText();
    }
  }
  
  if (allImages.size() >= 0) {
    imageMode(CENTER);                 //Image center is at parameter coordinates
    for (Image i : allImages){
      i.drawImage();
    }
  }
  
 //if (!dasBanner.bannerType.equals("not selected")) {
 if (selectedBanner != null) {
   rectMode(CORNER);
   dasBanner.drawBanner();
   noLoop();
  }
}



// Goes through the shape arrayList then text, then image to see if 
// the mouse and shape are close enough. If so, the object that is clicked
// will be set as the "clickedShape" or "clickedText" or "clickedImage"
// depending on the object's class. Then, "break" is used to stop the check and save cpu
// if mouse isn't close enough to any element, backgroundClicked will be true

void mouseClicked() {
  shapeClicked = false;                
  textClicked = false;
  imageClicked = false;
  backgroundClicked = false;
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
  
 for (Image i : allImages) {
    if ( mouseAndImageAreCloseEnough(i) ) {
      clickedImage = i;
      imageClicked = true;
      break;
    }
  }
  
 if (!shapeClicked && !imageClicked && !textClicked) {
   backgroundClicked = true;
 }
}



void mouseDragged () {
  println(backgroundClicked);
  
  // if we don't know what the mouse is dragging yet, then check which element is
  // being clicked.
  if (!elementBeingDragged) {    
    shapeClicked = false;
    textClicked = false;
    imageClicked = false;
    for (Shape s : allShapes) {
      if ( mouseAndShapeAreCloseEnough(s) ){
        clickedShape = s;
        shapeClicked = true;
        imageClicked = false;
        textClicked = false;
        //bannerClicked = false;
        //updateOrder("Shape", selectionOrder);
        println("shape", s.shapeTag, " has been dragged");
      }
    }
    
    for (Text t : allTexts) {
      if ( mouseAndTextAreCloseEnough(t) ){
        clickedText = t;
        textClicked = true;
        imageClicked = false;
        shapeClicked = false;
        //bannerClicked = false;
        //updateOrder("text", selectionOrder);
        println("text", t.textTag, " has been dragged");
      }
    }
    
    for (Image i : allImages) {
      if ( mouseAndImageAreCloseEnough(i) ){
        clickedImage = i;
        imageClicked = true;
        shapeClicked = false;
        textClicked = false;
        //bannerClicked = false;
        //updateOrder("Shape", selectionOrder);
      }
    }
    
    if (shapeClicked || textClicked || imageClicked) { //if any element is being dragged

      backgroundClicked = false;
      elementBeingDragged = true;
    }
    
    else {  //if no element is being dragged
      backgroundClicked = true;
      elementBeingDragged = false;
    }
  }
  
  
  if (elementBeingDragged) {  //if we alredy know which shape is being dragged

    if (shapeClicked) {
      clickedShape.pos.x = mouseX;
      clickedShape.pos.y = mouseY;
    }
    else if (textClicked){
      clickedText.pos.x = mouseX;
      clickedText.pos.y = mouseY;
    }
    else if (imageClicked) {
      clickedImage.pos.x = mouseX;
      clickedImage.pos.y = mouseY;
    }
    redraw();
  }

}
  
void mouseReleased() {
  elementBeingDragged = false;
}


//if enter is pressed why entering a text
//this only partly works rn but I'm too lazy to explain why it doesn't
void keyPressed() { 
  if ((key == ENTER || key == RETURN) && textClicked) {
    textClicked = false;
    allTexts.add(new Text(selectionOrder ,"", autoLenWid.x, black, allTexts.size(), autoFont));
    selectionOrder++;
    userTexts.setText("");
    clickedText = allTexts.get(allTexts.size() - 1);
  }
}
