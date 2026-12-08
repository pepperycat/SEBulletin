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
  //println("custom_slider1 - GCustomSlider >> GEvent." + event + " @ " + millis());
  if (shapeClicked) {
  color c = clickedShape.colour;
  clickedShape.colour = color(redSlider.getValueF(), green(c), blue(c));
redraw();
  }
} //_CODE_:redSlider:239466:

public void greenSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:greenSlider:597264:
  //println("custom_slider2 - GCustomSlider >> GEvent." + event + " @ " + millis());
  if (shapeClicked) {
    color c = clickedShape.colour;
    clickedShape.colour = color(red(c), greenSlider.getValueF(), blue(c));
  redraw();
  }
} //_CODE_:greenSlider:597264:

public void blueSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:blueSlider:379381:
  //println("custom_slider3 - GCustomSlider >> GEvent." + event + " @ " + millis());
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
  if (!clickedShape.shapeType.equals("circle") && !clickedShape.shapeType.equals("null")) {
    clickedShape.lengthNum = lengthSlider.getValueF();
    redraw();
  }
  
} //_CODE_:lengthSlider:632522:

public void WidthSliderClicked(GCustomSlider source, GEvent event) { //_CODE_:widthSlider:963333:
  //println("custom_slider5 - GCustomSlider >> GEvent." + event + " @ " + millis());
  if (!clickedShape.shapeType.equals("circle") && !clickedShape.shapeType.equals("null")) {
    clickedShape.widthNum = widthSlider.getValueF();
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
                                center.copy(), autoLenWid.copy(), autoCol));
    selectionOrder++;
  }
  
  else if (selectedShape.equals("circle")) {
    allShapes.add(new Shape(selectionOrder, allShapes.size(), selectedShape, 
                                       center.copy(), autoRadius, autoCol));
    selectionOrder++;
  }
  redraw();

} //_CODE_:shapeList:368629:

public void fontListClicked(GDropList source, GEvent event) { //_CODE_:fontList:517052:
  //println("dropList2 - GDropList >> GEvent." + event + " @ " + millis());
  fontChanged = true;  
  if ( textClicked ) {
    selectedFontType = fontList.getSelectedText();
    clickedText.fontName = selectedFontType;
    textFont = fontList.getSelectedText();
    //print(textFont);
    clickedText.changeFont();
    redraw();
  }

  
  
} //_CODE_:fontList:517052:

public void bannerListClicked(GDropList source, GEvent event) { //_CODE_:bannerList:917459:
    selectedBanner = bannerList.getSelectedText();

    if(selectedBanner.equals("banner1")) {
      print("Sfdsd");
      allBanners.add(new Banner (autoCol, autoSize, "banner1"));
    }
} //_CODE_:bannerList:917459:

public void widthChanged(GTextField source, GEvent event) { //_CODE_:xDimension:717097:
  println("yDimension - GTextField >> GEvent." + event + " @ " + millis());
} //_CODE_:xDimension:717097:

public void heightChanged(GTextField source, GEvent event) { //_CODE_:yDimension:928426:
  println("yDimension - GTextField >> GEvent." + event + " @ " + millis());
} //_CODE_:yDimension:928426:

public void templateListClicked(GDropList source, GEvent event) { //_CODE_:templateList:976152:
  if(templateList.getSelectedText().equals("template1")) {
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "circle",
                                new PVector(250, 400), 100, color(255)));
    selectionOrder++;
    
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "circle",
                                new PVector(250, 250), 50, color(255)));
    selectionOrder++;
    
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "circle",
                                new PVector(250, 165), 35, color(255)));
    selectionOrder++;
    
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "oval",
                                new PVector(237, 160), new PVector(10, 20), color(0)));
    selectionOrder++;
    
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "oval",
                                new PVector(263, 160), new PVector(10, 20), color(0)));
    selectionOrder++;
    
    int xButtons = 215;
    for(int i = 0; i < 8; i++) {
      allShapes.add(new Shape(selectionOrder, allShapes.size(), "circle",
                                  new PVector(250, xButtons), 5, color(0)));
      selectionOrder++;
      if(i == 2)
        xButtons += 35;
      
      else
        xButtons += 30;
    }
    
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "rectangle",
                                new PVector(175, 250), new PVector(50, 10), color(137, 81, 41)));
    selectionOrder++;
    
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "rectangle",
                                new PVector(325, 250), new PVector(50, 10), color(137, 81, 41)));
    selectionOrder++;
    
    Text thisText = new Text(selectionOrder, "Winter Jam!", 30, color(255), allTexts.size(), "Arial");
    allTexts.add(thisText);
    thisText.pos.x = 250;
    thisText.pos.y = 50;
    
    selectionOrder++;
  }
  
  else if(templateList.getSelectedText().equals("template2")) {
    xBoard = 700;
    yBoard = 700;
    Text thisText = new Text(selectionOrder, "Geometry Class", 30, color(0), allTexts.size(), "Arial");
    allTexts.add(thisText);
    thisText.pos.x = 250;
    thisText.pos.y = 50;
    selectionOrder++;
    
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "circle", new PVector(200, 200), 37.5, color(17, 160, 200)));
    selectionOrder++;
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "rectangle", new PVector(200, 200), new PVector(75, 0), color(0)));
    selectionOrder++;
    
    thisText = new Text(selectionOrder, "Diameter is 75 units", 20, color(0), allTexts.size(), "Arial");
    allTexts.add(thisText);
    thisText.pos.x = 200;
    thisText.pos.y = 250;
    selectionOrder++;
    
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "triangle", new PVector(300, 400), new PVector(100, 45), color(255, 0, 255)));
    selectionOrder++;
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "rectangle", new PVector(300, 400), new PVector(0,45), color(0)));
    selectionOrder++;
    
    thisText = new Text(selectionOrder, "45 units", 10, color(0), allTexts.size(), "Arial");
    allTexts.add(thisText);
    thisText.pos.x = 320;
    thisText.pos.y = 415;
    selectionOrder++;
    
    thisText = (new Text(selectionOrder, "100 units", 15, color(0), allTexts.size(), "Arial"));
    allTexts.add(thisText);
    thisText.pos.x = 300;
    thisText.pos.y = 427;
    selectionOrder++;
    
    thisText = (new Text(selectionOrder, "Area = base times height all divided by 2", 20, color(0), allTexts.size(), "times new roman"));
    allTexts.add(thisText);
    thisText.pos.x = 300;
    thisText.pos.y = 350;
    selectionOrder++;
    
    allShapes.add(new Shape(selectionOrder, allShapes.size(), "rectangle", new PVector(250, 250), new PVector(500,0), color(0)));
    selectionOrder++;
    xBoard += 200;
    yBoard += 200;
    redraw();
  }
} //_CODE_:templateList:976152:

public void deleteButtonClicked(GButton source, GEvent event) { //_CODE_:deleteButton:293897:
  println("deleteButton - GButton >> GEvent." + event + " @ " + millis());
} //_CODE_:deleteButton:293897:

public void clearButtonClicked(GButton source, GEvent event) { //_CODE_:clearButton:635658:
  println("button1 - GButton >> GEvent." + event + " @ " + millis());
} //_CODE_:clearButton:635658:

public void boardNameTextClicked(GTextField source, GEvent event) { //_CODE_:boardNameText:807698:
  println("boardNameText - GTextField >> GEvent." + event + " @ " + millis());
} //_CODE_:boardNameText:807698:

public void exportButtonClicked(GButton source, GEvent event) { //_CODE_:exportButton:298792:
  println("exportButton - GButton >> GEvent." + event + " @ " + millis());
} //_CODE_:exportButton:298792:

public void textFieldChanged(GTextField source, GEvent event) { //_CODE_:textField:374617:
  //println("textField - GTextField >> GEvent." + event + " @ " + millis());
  String typing = textField.getText();
  //allTexts.add(new Text(typing, autoLenWid.x, autoCol, allTexts.size(), autoFont));
  allTexts.get(0).typing = typing;
  println(allTexts.size());
  println("text is:", typing);
  
  redraw();
  
} //_CODE_:textField:374617:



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
  fontList = new GDropList(window1, 10, 65, 90, 100, 4, 10);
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
  clearButton = new GButton(window1, 311, 155, 60, 30);
  clearButton.setText("Clear");
  clearButton.setLocalColorScheme(GCScheme.RED_SCHEME);
  clearButton.addEventHandler(this, "clearButtonClicked");
  titleLabel = new GLabel(window1, 115, 199, 80, 20);
  titleLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  titleLabel.setText("Name Board:");
  titleLabel.setOpaque(false);
  boardNameText = new GTextField(window1, 200, 200, 120, 30, G4P.SCROLLBARS_NONE);
  boardNameText.setOpaque(true);
  boardNameText.addEventHandler(this, "boardNameTextClicked");
  exportButton = new GButton(window1, 350, 195, 60, 30);
  exportButton.setText("Export");
  exportButton.addEventHandler(this, "exportButtonClicked");
  textField = new GTextField(window1, 155, 224, 120, 30, G4P.SCROLLBARS_NONE);
  textField.setOpaque(true);
  textField.addEventHandler(this, "textFieldChanged");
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
GTextField boardNameText; 
GButton exportButton; 
GTextField textField; 
