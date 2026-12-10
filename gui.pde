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
  float sliderValue = pow(2, lengthSlider.getValueF());

  if (shapeClicked) {
    if (!clickedShape.shapeType.equals("Circle") && !clickedShape.shapeType.equals("null")) {
      clickedShape.lengthNum  = pow(2,lengthSlider.getValueF());
      
      if (clickedShape.shapeType.equals("Square")) {
        clickedShape.squareDimension = pow(2,lengthSlider.getValueF());
      }
      
    }
    redraw();
  }
  
  else if (imageClicked) {
    clickedImage.lengthNum = pow(2, lengthSlider.getValueF()); //image length = 2^(slider value)
    redraw();
  }
  
} //_CODE_:lengthSlider:632522:

public void WidthSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:widthSlider:963333:
  float sliderValue = pow(2, widthSlider.getValueF());
  
  if (textClicked) {
    clickedText.size = sliderValue; 
    clickedText.font = createFont(clickedText.fontName, clickedText.size);
    redraw();
  }
  
  else if (shapeClicked) {
    if (!clickedShape.shapeType.equals("Circle") && !clickedShape.shapeType.equals("null")) {
      clickedShape.widthNum = sliderValue;
      
      if (clickedShape.shapeType.equals("Square")) {
        clickedShape.squareDimension = sliderValue; //square sidelength = length = 2^(slider value)
      }
      
    }
    redraw();
  }

  
  else if (imageClicked) {
    clickedImage.widthNum = sliderValue; //image length = 2^(slider value)
    redraw();
  }
  
} //_CODE_:widthSlider:963333:

public void RadiusSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:radiusSlider:229789:
  
  //change circle radius to = 2^(slider value)
  try {
    if (clickedShape.shapeType.equals("Circle")) {
    clickedShape.diameter = pow(2, radiusSlider.getValueF()); // circle diameter = 2^(slider value)
    redraw();
    }
  } catch( Exception e) {
  }
} //_CODE_:radiusSlider:229789:

public void ShapeListClicked(GDropList source, GEvent event) { //_CODE_:shapeList:368629:
  selectedShape = shapeList.getSelectedText();

  if( !selectedShape.equals("Shapes") && !selectedShape.equals("Circle") ) {
    allShapes.add(new Shape(selectionOrder, allShapes.size() - 1, selectedShape,
                                shapeCenter.copy(), autoLenWid.copy(), white));

  }
  
  else if (selectedShape.equals("Circle")) {
    allShapes.add(new Shape(selectionOrder, allShapes.size() - 1, selectedShape, 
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
  if (textClicked && clickedText != null) {

    selectedFont = fontList.getSelectedText();

    clickedText.fontName = selectedFont;
    clickedText.font = createFont(
      clickedText.fontName,
      clickedText.size
    );

    redraw();
  } //_CODE_:fontList:517052:
}

public void bannerListClicked(GDropList source, GEvent event) { //_CODE_:bannerList:917459:
  selectedBanner = bannerList.getSelectedText();
  dasBanner.bannerType = selectedBanner;
  redraw();
  
  //if allBanners.size>
  
} //_CODE_:bannerList:917459:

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
  clear();
  if(templateList.getSelectedText().equals("Snowman")) {
    addSnowman();
  }
  
  else if(templateList.getSelectedText().equals("Math")) {
    addMath();
  }
  
  else if(templateList.getSelectedText().equals("Rocket")) {
    addRocket();
  }
  redraw();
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
    if(allTexts.size() == 0) {
      textClicked = false;
      selectionOrder--;
      userTexts.setText("");
    }
  }
  redraw();
} //_CODE_:deleteButton:293897:

public void clearButtonClicked(GButton source, GEvent event) { //_CODE_:clearButton:635658:
  clear();
} //_CODE_:clearButton:635658:

public void textChanged(GTextField source, GEvent event) {

  // Ignore changes made programmatically
  if (settingUserText) {
    return;
  }

  String input = source.getText();

  // Only process actual text changes and ENTER events
  if (event != GEvent.CHANGED && event != GEvent.ENTERED) {
    return;
  }

  // Don't create a new Text object for an empty input
  if (clickedText == null && input.length() == 0) {
    return;
  }

  // Create a new Text object existing one isn't being edited
  if (clickedText == null) {
    clickedText = new Text(
      selectionOrder,
      input,
      autoLenWid.x,
      black,
      allTexts.size(),
      autoFont
    );

    allTexts.add(clickedText);
    selectionOrder++;
  }

  // Assign the current text field contents to the selected Text
  clickedText.typing = input;

  //Update selection states
  textClicked = true;
  shapeClicked = false;
  imageClicked = false;
  backgroundClicked = false;

  //If ENTER was pressed, finish editing this text
  if (event == GEvent.ENTERED && !input.trim().isEmpty()) {

    updateUserTextField("");

    clickedText = null;
    textClicked = false;
  }

  redraw();
}

public void imageListClicked(GDropList source, GEvent event) { //_CODE_:imageList:908332:
  //println("imageList - GDropList >> GEvent." + event + " @ " + millis());
  if (initialImages.get(0) instanceof PImage) {
  }
  try {
    selectedImage = int(imageList.getSelectedText());
    println(selectedImage);
    allImages.add(new Image(selectionOrder, initialImages.get(selectedImage), imageCenter.copy(), autoLenWid.copy()));
  }catch (Exception e) {
    //do nothing
  }
  
  selectionOrder++;
  clickedImage = allImages.get(allImages.size() - 1);
  imageClicked = true;
  shapeClicked = false;
  textClicked = false;
  backgroundClicked = false;
  redraw();
  
}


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
  redSlider.setLocalColorScheme(GCScheme.RED_SCHEME);
  redSlider.setOpaque(false);
  redSlider.addEventHandler(this, "redSliderClicked");
  greenSlider = new GCustomSlider(window1, 140, 55, 100, 40, "grey_blue");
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
  lengthSlider.setLimits(4.0, 1.0, 10.0);
  lengthSlider.setNumberFormat(G4P.DECIMAL, 2);
  lengthSlider.setOpaque(false);
  lengthSlider.addEventHandler(this, "LengthSliderClicked");
  widthSlider = new GCustomSlider(window1, 310, 10, 100, 40, "grey_blue");
  widthSlider.setLimits(4.0, 1.0, 10.0);
  widthSlider.setNumberFormat(G4P.DECIMAL, 2);
  widthSlider.setOpaque(false);
  widthSlider.addEventHandler(this, "WidthSliderClicked");
  radiusSlider = new GCustomSlider(window1, 310, 100, 100, 40, "grey_blue");
  radiusSlider.setLimits(4.0, 1.0, 10.0);
  radiusSlider.setNumberFormat(G4P.DECIMAL, 2);
  radiusSlider.setOpaque(false);
  radiusSlider.addEventHandler(this, "RadiusSliderClicked");
  shapeList = new GDropList(window1, 10, 20, 90, 140, 6, 10);
  shapeList.setItems(loadStrings("list_368629"), 0);
  shapeList.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  shapeList.addEventHandler(this, "ShapeListClicked");
  fontList = new GDropList(window1, 10, 80, 90, 100, 4, 10);
  fontList.setItems(loadStrings("list_517052"), 0);
  fontList.addEventHandler(this, "fontListClicked");
  bannerList = new GDropList(window1, 10, 110, 90, 100, 4, 10);
  bannerList.setItems(loadStrings("list_917459"), 0);
  bannerList.setLocalColorScheme(GCScheme.PURPLE_SCHEME);
  bannerList.addEventHandler(this, "bannerListClicked");
  redLabel = new GLabel(window1, 115, 20, 20, 20);
  redLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  redLabel.setText("R");
  redLabel.setLocalColorScheme(GCScheme.RED_SCHEME);
  redLabel.setOpaque(false);
  greenLabel = new GLabel(window1, 115, 65, 20, 20);
  greenLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  greenLabel.setText("G");
  greenLabel.setLocalColorScheme(GCScheme.GREEN_SCHEME);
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
  xDimension = new GTextField(window1, 68, 203, 60, 25, G4P.SCROLLBARS_NONE);
  xDimension.setOpaque(true);
  xDimension.addEventHandler(this, "widthChanged");
  yDimension = new GTextField(window1, 195, 203, 60, 25, G4P.SCROLLBARS_NONE);
  yDimension.setOpaque(true);
  yDimension.addEventHandler(this, "heightChanged");
  xLabel = new GLabel(window1, 10, 200, 55, 30);
  xLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  xLabel.setText("Board Length");
  xLabel.setOpaque(false);
  yLabel = new GLabel(window1, 141, 201, 50, 30);
  yLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  yLabel.setText("Board Height");
  yLabel.setOpaque(false);
  templateList = new GDropList(window1, 10, 140, 90, 100, 4, 10);
  templateList.setItems(loadStrings("list_976152"), 0);
  templateList.setLocalColorScheme(GCScheme.YELLOW_SCHEME);
  templateList.addEventHandler(this, "templateListClicked");
  deleteButton = new GButton(window1, 270, 200, 60, 30);
  deleteButton.setText("Delete");
  deleteButton.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  deleteButton.addEventHandler(this, "deleteButtonClicked");
  clearButton = new GButton(window1, 350, 200, 60, 31);
  clearButton.setText("Clear");
  clearButton.setLocalColorScheme(GCScheme.RED_SCHEME);
  clearButton.addEventHandler(this, "clearButtonClicked");
  titleLabel = new GLabel(window1, 140, 160, 65, 20);
  titleLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  titleLabel.setText("Enter Text:");
  titleLabel.setOpaque(false);
  userTexts = new GTextField(window1, 225, 155, 160, 30, G4P.SCROLLBARS_NONE);
  userTexts.setOpaque(true);
  userTexts.addEventHandler(this, "textChanged");
  imageList = new GDropList(window1, 10, 50, 90, 180, 8, 10);
  imageList.setItems(loadStrings("list_908332"), 0);
  imageList.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  imageList.addEventHandler(this, "imageListClicked");
  label1 = new GLabel(window1, 178, 205, 20, 20);
  label1.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  label1.setText(":");
  label1.setOpaque(false);
  label2 = new GLabel(window1, 50, 205, 20, 20);
  label2.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  label2.setText(":");
  label2.setOpaque(false);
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
GTextField userTexts; 
GDropList imageList; 
GLabel label1; 
GLabel label2; 
