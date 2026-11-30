class Shape {
  
////////////////Fields
  int shapeTag;
  String shapeType;
  PVector pos;
  float widthNum;
  float lengthNum;
  float diameter;
  color colour;
  Boolean isClicked;
  
  
  
////////////////Constructors
  
//square, rect, triangle, and oval constructor
  Shape(int sTag, String type, PVector xy, PVector widlen, color c) {
    this.shapeTag = sTag;
    this.shapeType = type;
    this.pos = xy;
    this.widthNum = widlen.x;
    this.lengthNum = widlen.y;
    this.colour = c;
  }
  
//circle constructor
  Shape(int sTag, String type, PVector xy, float rad, color c) {
    this.shapeTag = sTag;
    this.shapeType = type;
    this.pos = xy;
    this.diameter = rad*2;
    this.colour = c;
  }



////////////////Methods

  void drawShape() {
    fill(this.colour);
    float halfWidth = this.widthNum/2;
    
    ////////////////////////SQUARE////////////////////////
    if (this.shapeType.equals("square")) {
      rect(center.x - halfWidth, center.y - halfWidth, this.widthNum, this.lengthNum);
    }
    
    ////////////////////////RECTANGLE////////////////////////
    if (this.shapeType.equals("rectangle")) {
      rect(center.x - halfWidth, center.y - halfWidth, this.widthNum, this.lengthNum);
    }

    ////////////////////////TRIANGLE////////////////////////
    if (this.shapeType.equals("triangle")) {
      //bottom left, top, bottom right
      triangle(center.x - halfWidth, center.y + halfWidth, center.x, center.y - halfWidth,
               center.x + halfWidth, center.y + halfWidth);
    }
    
    ////////////////////////OVAL////////////////////////
    if (this.shapeType.equals("oval")) {
      ellipse(center.x, center.y, this.widthNum, this.lengthNum);
    }
    
    ////////////////////////CIRCLE////////////////////////
    if (this.shapeType.equals("circle")) {
      circle(center.x, center.y, this.diameter);
      //circle(center.x, center.y, 500);
    }
    
  }
  
}
