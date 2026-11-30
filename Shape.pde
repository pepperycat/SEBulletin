class Shape {
  
////////////////Fields
  int order;
  int shapeTag;
  String shapeType;
  PVector pos;
  float widthNum;
  float lengthNum;
  float diameter;
  color colour;
  Boolean isClicked;
  float size; //temporary to calculate distance between mouse-click and shape
  
  
  
////////////////Constructors
  
//square, rect, triangle, and oval constructor
  Shape(int ord, int sTag, String type, PVector xy, PVector widlen, color c) {
    this.order = ord;
    this.shapeTag = sTag;
    this.shapeType = type;
    this.pos = xy;
    this.widthNum = widlen.x;
    this.lengthNum = widlen.y;
    this.colour = c;
    
    this.size = 50; //temporary
  }
  
//circle constructor
  Shape(int ord, int sTag, String type, PVector xy, float rad, color c) {
    this.order = ord;
    this.shapeTag = sTag;
    this.shapeType = type;
    this.pos = xy;
    this.diameter = rad*2;
    this.colour = c;
    
    this.size = 50; //temporary
  }



////////////////Methods

  void drawShape() {
    fill(this.colour);
    float halfWidth = this.widthNum/2;
    float halfLength = this.lengthNum/2;
    
    ////////////////////////SQUARE////////////////////////
    if (this.shapeType.equals("square")) {
      rect(this.pos.x, this.pos.y, this.widthNum, this.lengthNum);
    }
    
    ////////////////////////RECTANGLE////////////////////////
    if (this.shapeType.equals("rectangle")) {
      rect(this.pos.x, this.pos.y, this.widthNum, this.lengthNum);
    }

    ////////////////////////TRIANGLE////////////////////////
    if (this.shapeType.equals("triangle")) {
      //bottom left, top, bottom right
      triangle(this.pos.x - halfWidth, this.pos.y + halfLength, this.pos.x, this.pos.y - halfLength,
               this.pos.x + halfWidth, this.pos.y + halfLength);
    }
    
    ////////////////////////OVAL////////////////////////
    if (this.shapeType.equals("oval")) {
      ellipse(this.pos.x, this.pos.y, this.widthNum, this.lengthNum);
    }
    
    ////////////////////////CIRCLE////////////////////////
    if (this.shapeType.equals("circle")) {
      circle(this.pos.x, this.pos.y, this.diameter);
      //circle(this.pos.x, this.pos.y, 500);
    }
    
  }
  
}
