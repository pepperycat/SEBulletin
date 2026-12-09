/* =========================================================
 * ====                   WARNING                        ===
 * =========================================================
 * The code in this tab has been generated from the GUI form
 * designer and care should be taken when editing this file.
 * Only add/edit code inside the event handlers i.e. only
 * use lines between the matching comment tags. e.g.

 void myBtnEvents(GButton button) { //_CODE_:button1:12356:
     // It is safe to enter your event code here  
 } //_CODE_:button1:12356:
 
 * Do not rename this tab!
 * =========================================================
 */

synchronized public void win_draw1(PApplet appc, GWinData data) { //_CODE_:window1:327065:
  appc.background(230);
} //_CODE_:window1:327065:

public void redSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:redSlider:239466:
  if (backgroundClicked) {
    color c = backgroundCol;
    backgroundCol = color(redSlider.getValueF(), green(c), blue(c));
    redraw();
  }
  
  if (shapeClicked) {
    color c = clickedShape.colour;
    clickedShape.colour = color(redSlider.getValueF(), green(c), blue(c));
    redraw();
  }
  
  if (textClicked) {
    color c = clickedText.colour;
    clickedText.colour = color(redSlider.getValueF(), green(c), blue(c));
    redraw();
  }
} //_CODE_:redSlider:239466:

public void greenSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:greenSlider:597264:
  //println("custom_slider2 - GCustomSlider >> GEvent." + event + " @ " + millis());
  if (backgroundClicked) {
    color c = backgroundCol;
    backgroundCol = color(red(c), greenSlider.getValueF(), blue(c));
    redraw();
    println(green(backgroundCol));
  }
  
  if (shapeClicked) {
    println("yoyoyo");
    color c = clickedShape.colour;
    clickedShape.colour = color(red(c), greenSlider.getValueF(), blue(c));
    redraw();
  }
  
  if (textClicked) {
    color c = clickedText.colour;
    clickedText.colour = color(red(c), greenSlider.getValueF(), blue(c));
    redraw();
  }
  
} //_CODE_:greenSlider:597264:

public void blueSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:blueSlider:379381:
  //println("custom_slider3 - GCustomSlider >> GEvent." + event + " @ " + millis());
  if (backgroundClicked) {
    color c = backgroundCol;
    backgroundCol = color(red(c), green(c), blueSlider.getValueF());
    redraw();
  }
  
  if (shapeClicked) {
    color c = clickedShape.colour;
    clickedShape.colour = color(red(c), green(c), blueSlider.getValueF());
    redraw();
  }
  
  if (textClicked) {
    color c = clickedText.colour;
    clickedText.colour = color(red(c), green(c), blueSlider.getValueF());
    redraw();
  }
  
} //_CODE_:blueSlider:379381:

public void LengthSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:lengthSlider:632522:
  //println("custom_slider4 - GCustomSlider >> GEvent." + event + " @ " + millis());
  if (shapeClicked) {
    if (!clickedShape.shapeType.equals("circle") && !clickedShape.shapeType.equals("null")) {
      clickedShape.lengthNum = lengthSlider.getValueF();
    }
    redraw();
  }
  
  else if (imageClicked) {
    clickedImage.lengthNum = lengthSlider.getValueF();
    redraw();
  }
  
} //_CODE_:lengthSlider:632522:

public void WidthSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:widthSlider:963333:
  //println("custom_slider5 - GCustomSlider >> GEvent." + event + " @ " + millis());
  if (textClicked) {
    clickedText.size = widthSlider.getValueF(); 
    clickedText.font = createFont(clickedText.fontName, clickedText.size);
    redraw();
  }
  
  else if (shapeClicked) {
    if (!clickedShape.shapeType.equals("circle") && !clickedShape.shapeType.equals("null")) {
      clickedShape.widthNum = widthSlider.getValueF();
    }
    redraw();
  }
  
  else if (imageClicked) {
    clickedImage.widthNum = widthSlider.getValueF();
    redraw();
  }
  
} //_CODE_:widthSlider:963333:

public void RadiusSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:radiusSlider:229789:
  //println("custom_slider6 - GCustomSlider >> GEvent." + event + " @ " + millis());

  if (clickedShape.shapeType.equals("circle")) {
    clickedShape.diameter = radiusSlider.getValueF();
    redraw();
  }
} //_CODE_:radiusSlider:229789:

public void ShapeListClicked(GDropList source, GEvent event) { //_CODE_:shapeList:368629:
  //println("dropList1 - GDropList >> GEvent." + event + " @ " + millis());
  selectedShape = shapeList.getSelectedText();

  
  if( !selectedShape.equals("Shapes") && !selectedShape.equals("circle") ) {
    allShapes.add(new Shape(selectionOrder, allShapes.size(), selectedShape,
                                shapeCenter.copy(), autoLenWid.copy(), white));

  }
  
  else if (selectedShape.equals("circle")) {
    allShapes.add(new Shape(selectionOrder, allShapes.size(), selectedShape, 
                                       shapeCenter.copy(), autoRadius, white));

  }
  
  selectionOrder++;
  clickedShape = allShapes.get(allShapes.size() - 1);
  shapeClicked = true;
  imageClicked = false;
  textClicked = false;
  redraw();

} //_CODE_:shapeList:368629:

public void fontListClicked(GDropList source, GEvent event) { //_CODE_:fontList:517052:
  //println("dropList2 - GDropList >> GEvent." + event + " @ " + millis());
    
  if ( textClicked ) {
    selectedFont = fontList.getSelectedText();
    clickedText.font = createFont(selectedFont, clickedText.size);
    redraw();
  }

} //_CODE_:fontList:517052:

public void bannerListClicked(GDropList source, GEvent event) { //_CODE_:bannerList:917459:
  selectedBanner = bannerList.getSelectedText();
  dasBanner.bannerType = selectedBanner;
  redraw();
  
  //if allBanners.size>
  
} //_CODE_:bannerList:917459:} //_CODE_:bannerList:917459:

public void widthChanged(GTextField source, GEvent event) { //_CODE_:xDimension:717097:
  String input = xDimension.getText();

  try {
    xBoard =  int(input);
  } catch (Exception e) {
    println("a string has been entered");
  }
  
  if (xBoard == int(input)) {
    surface.setSize(xBoard, yBoard+100);  
  }
  redraw();
} //_CODE_:xDimension:717097:

public void heightChanged(GTextField source, GEvent event) { //_CODE_:yDimension:928426:
  String input = yDimension.getText();
  
  try {
    yBoard =  int(input);
  } catch (Exception e) {
    println("a string has been entered");
  }
  
  if (yBoard == int(input)) {
    surface.setSize(xBoard, yBoard+100);  
  }
  redraw();
} //_CODE_:yDimension:928426:

public void templateListClicked(GDropList source, GEvent event) { //_CODE_:templateList:976152:
  println("templateList - GDropList >> GEvent." + event + " @ " + millis());
} //_CODE_:templateList:976152:

public void deleteButtonClicked(GButton source, GEvent event) { //_CODE_:deleteButton:293897:
  if(shapeClicked) {
    allShapes.remove(clickedShape);
    clickedShape = null;
  }
  
  if(imageClicked) {
    allImages.remove(clickedImage);
    clickedImage = null;
  }
  
  if(textClicked) {
    allTexts.remove(clickedText);
    clickedText = null;
    userTexts.setText("");
    if(allTexts.size() <= 0) {
      textClicked = false;
      allTexts.add(new Text(selectionOrder ,"", autoLenWid.x, black, allTexts.size(), autoFont));
      selectionOrder++;
      userTexts.setText("");
      clickedText = allTexts.get(allTexts.size() - 1);
    }
    
  }
  redraw();
} //_CODE_:deleteButton:293897:

public void clearButtonClicked(GButton source, GEvent event) { //_CODE_:clearButton:635658:
  allShapes.clear();
  allTexts.clear();
  allImages.clear();
  selectionOrder = 0;
  allTexts.add(new Text(selectionOrder ,"", autoLenWid.x, black, allTexts.size(), autoFont));
  clickedText = allTexts.get(0);
  userTexts.setText("");
  shapeClicked = false;
  textClicked = false;
  elementBeingDragged = false;
  selectedShape = null;
  selectedFont = null; 
  selectedBanner = null;
  redraw();


} //_CODE_:clearButton:635658:

public void exportButtonClicked(GButton source, GEvent event) { //_CODE_:exportButton:298792:
  println("exportButton - GButton >> GEvent." + event + " @ " + millis());
} //_CODE_:exportButton:298792:

public void textChanged(GTextField source, GEvent event) { //_CODE_:userTexts:374617:
  if (event == GEvent.ENTERED && !userTexts.getText().equals("")) {
    textClicked = false;
    allTexts.add(new Text(selectionOrder ,"", autoLenWid.x, black, allTexts.size(), autoFont));
    selectionOrder++;
    userTexts.setText("");
    clickedText = allTexts.get(allTexts.size() - 1);
  }

  textClicked = true;
  shapeClicked = false;
  backgroundClicked = false;
  imageClicked = false;
  //clickedText = allTexts.get(allTexts.size() - 1); I think this works better
  clickedText.typing = userTexts.getText();
  redraw();

} //_CODE_:userTexts:374617:

public void imageListClicked(GDropList source, GEvent event) { //_CODE_:imageList:908332:
  //println("imageList - GDropList >> GEvent." + event + " @ " + millis());
  if (initialImages.get(0) instanceof PImage) {
  }
  try {
    selectedImage = int(imageList.getSelectedText());
    println(selectedImage);
    allImages.add(new Image(selectionOrder, initialImages.get(selectedImage), imageCenter.copy(), autoLenWid.copy()));
  }catch (Exception e) {
    
  }
  
  selectionOrder++;
  clickedImage = allImages.get(allImages.size() - 1);
  imageClicked = true;
  shapeClicked = false;
  textClicked = false;
  backgroundClicked = false;
  redraw();
  
  
} //_CODE_:imageList:908332:



// Create all the GUI controls. 
// autogenerated do not edit
public void createGUI(){
  G4P.messagesEnabled(false);
  G4P.setGlobalColorScheme(GCScheme.BLUE_SCHEME);
  G4P.setMouseOverEnabled(false);
  surface.setTitle("Sketch Window");
  window1 = GWindow.getWindow(this, "Window title", 0, 0, 445, 255, JAVA2D);
  window1.noLoop();
  window1.setActionOnClose(G4P.KEEP_OPEN);
  window1.addDrawHandler(this, "win_draw1");
  redSlider = new GCustomSlider(window1, 140, 10, 100, 40, "grey_blue");
  redSlider.setLimits(100.0, 0.0, 255.0);
  redSlider.setNumberFormat(G4P.DECIMAL, 2);
  redSlider.setOpaque(false);
  redSlider.addEventHandler(this, "redSliderClicked");
  greenSlider = new GCustomSlider(window1, 142, 55, 100, 40, "grey_blue");
  greenSlider.setLimits(100.0, 0.0, 255.0);
  greenSlider.setNumberFormat(G4P.DECIMAL, 2);
  greenSlider.setOpaque(false);
  greenSlider.addEventHandler(this, "greenSliderClicked");
  blueSlider = new GCustomSlider(window1, 140, 100, 100, 40, "grey_blue");
  blueSlider.setLimits(100.0, 0.0, 255.0);
  blueSlider.setNumberFormat(G4P.DECIMAL, 2);
  blueSlider.setOpaque(false);
  blueSlider.addEventHandler(this, "blueSliderClicked");
  lengthSlider = new GCustomSlider(window1, 310, 55, 100, 40, "grey_blue");
  lengthSlider.setLimits(50.0, 1.0, 100.0);
  lengthSlider.setNumberFormat(G4P.DECIMAL, 2);
  lengthSlider.setOpaque(false);
  lengthSlider.addEventHandler(this, "LengthSliderClicked");
  widthSlider = new GCustomSlider(window1, 310, 10, 100, 40, "grey_blue");
  widthSlider.setLimits(50.0, 1.0, 100.0);
  widthSlider.setNumberFormat(G4P.DECIMAL, 2);
  widthSlider.setOpaque(false);
  widthSlider.addEventHandler(this, "WidthSliderClicked");
  radiusSlider = new GCustomSlider(window1, 310, 100, 100, 40, "grey_blue");
  radiusSlider.setLimits(50.0, 1.0, 100.0);
  radiusSlider.setNumberFormat(G4P.DECIMAL, 2);
  radiusSlider.setOpaque(false);
  radiusSlider.addEventHandler(this, "RadiusSliderClicked");
  shapeList = new GDropList(window1, 10, 20, 90, 140, 6, 10);
  shapeList.setItems(loadStrings("list_368629"), 0);
  shapeList.addEventHandler(this, "ShapeListClicked");
  fontList = new GDropList(window1, 10, 80, 90, 100, 4, 10);
  fontList.setItems(loadStrings("list_517052"), 0);
  fontList.addEventHandler(this, "fontListClicked");
  bannerList = new GDropList(window1, 10, 110, 90, 100, 4, 10);
  bannerList.setItems(loadStrings("list_917459"), 0);
  bannerList.addEventHandler(this, "bannerListClicked");
  redLabel = new GLabel(window1, 115, 20, 20, 20);
  redLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  redLabel.setText("R");
  redLabel.setOpaque(false);
  greenLabel = new GLabel(window1, 115, 65, 20, 20);
  greenLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  greenLabel.setText("G");
  greenLabel.setOpaque(false);
  blueLabel = new GLabel(window1, 115, 110, 20, 20);
  blueLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  blueLabel.setText("B");
  blueLabel.setOpaque(false);
  widthLabel = new GLabel(window1, 265, 20, 40, 20);
  widthLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  widthLabel.setText("Width");
  widthLabel.setOpaque(false);
  lengthLabel = new GLabel(window1, 260, 65, 45, 20);
  lengthLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  lengthLabel.setText("Length");
  lengthLabel.setOpaque(false);
  radiusLabel = new GLabel(window1, 260, 110, 45, 20);
  radiusLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  radiusLabel.setText("Radius");
  radiusLabel.setOpaque(false);
  xDimension = new GTextField(window1, 35, 155, 50, 30, G4P.SCROLLBARS_NONE);
  xDimension.setOpaque(true);
  xDimension.addEventHandler(this, "widthChanged");
  yDimension = new GTextField(window1, 35, 195, 50, 30, G4P.SCROLLBARS_NONE);
  yDimension.setOpaque(true);
  yDimension.addEventHandler(this, "heightChanged");
  xLabel = new GLabel(window1, 10, 160, 20, 20);
  xLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  xLabel.setText("x");
  xLabel.setOpaque(false);
  yLabel = new GLabel(window1, 10, 200, 20, 20);
  yLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  yLabel.setText("y");
  yLabel.setOpaque(false);
  templateList = new GDropList(window1, 120, 160, 90, 100, 4, 10);
  templateList.setItems(loadStrings("list_976152"), 0);
  templateList.addEventHandler(this, "templateListClicked");
  deleteButton = new GButton(window1, 240, 155, 60, 30);
  deleteButton.setText("Delete");
  deleteButton.setLocalColorScheme(GCScheme.RED_SCHEME);
  deleteButton.addEventHandler(this, "deleteButtonClicked");
  clearButton = new GButton(window1, 311, 155, 60, 31);
  clearButton.setText("Clear");
  clearButton.setLocalColorScheme(GCScheme.RED_SCHEME);
  clearButton.addEventHandler(this, "clearButtonClicked");
  titleLabel = new GLabel(window1, 115, 200, 80, 20);
  titleLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  titleLabel.setText("Enter Text:");
  titleLabel.setOpaque(false);
  exportButton = new GButton(window1, 350, 195, 60, 30);
  exportButton.setText("Export");
  exportButton.addEventHandler(this, "exportButtonClicked");
  userTexts = new GTextField(window1, 200, 195, 120, 30, G4P.SCROLLBARS_NONE);
  userTexts.setOpaque(true);
  userTexts.addEventHandler(this, "textChanged");
  imageList = new GDropList(window1, 10, 50, 90, 180, 8, 10);
  imageList.setItems(loadStrings("list_908332"), 0);
  imageList.addEventHandler(this, "imageListClicked");
  window1.loop();
}

// Variable declarations 
// autogenerated do not edit
GWindow window1;
GCustomSlider redSlider; 
GCustomSlider greenSlider; 
GCustomSlider blueSlider; 
GCustomSlider lengthSlider; 
GCustomSlider widthSlider; 
GCustomSlider radiusSlider; 
GDropList shapeList; 
GDropList fontList; 
GDropList bannerList; 
GLabel redLabel; 
GLabel greenLabel; 
GLabel blueLabel; 
GLabel widthLabel; 
GLabel lengthLabel; 
GLabel radiusLabel; 
GTextField xDimension; 
GTextField yDimension; 
GLabel xLabel; 
GLabel yLabel; 
GDropList templateList; 
GButton deleteButton; 
GButton clearButton; 
GLabel titleLabel; 
GButton exportButton; 
GTextField userTexts; 
GDropList imageList; 
