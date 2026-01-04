class Text {
  
  float size = 16; 
  float new_size;
  float new_sizeX;
  float new_sizeY;
  
  int alX = CENTER;
  int alY = CENTER;
  
  int col = 255;
  
  boolean autoReSizeLessX = true;
  boolean autoReSizeMoreX = true;
  boolean autoReSizeLessY = true;
  boolean autoReSizeMoreY = true;
    
  void autoReSizeMode(boolean a, boolean b, boolean c, boolean d) {
  autoReSizeLessX = a;
  autoReSizeMoreX = b;
  autoReSizeLessY = c;
  autoReSizeMoreY = d;  
  }
  
  void setSize(float i) {size = i;}
  void setAlign(int a, int b) {alX = a; alY = b;}
  void setAlignX(int a) {alX = a;}
  void setAlignY(int a) {alY = a;}
  void setColor(int a) {col = a;}
 
  float getNew_size() {return new_size;}
  float getSize() {return size;}
  int getAlignX() {return alX;}
  int getAlignY() {return alY;}
  int getCol() {return col;}
  
 
  void display(String str, float x, float y) {
    textSize(size);
    textAlign(alX, alY);
    fill(col);

    text(str, x, y);
  }
  
  void display(String str, float x, float y, float sizeX, float sizeY) {
    textSize(size);
    textAlign(alX, alY);
    fill(col);
    if(autoReSizeLessX | autoReSizeMoreX | autoReSizeLessY | autoReSizeMoreY) {
      if (autoReSizeLessX & textWidth(str) < sizeX) {new_sizeX = sizeX / (str.length()*0.55);}
      if (autoReSizeMoreX & textWidth(str) > sizeX) {new_sizeX = sizeX / (str.length()*0.55);}
      
      if(!autoReSizeMoreX & !autoReSizeLessX) new_sizeX = pow(10, 10);
      
      if (autoReSizeLessY & size < sizeY) {new_sizeY = sizeY;}
      if (autoReSizeMoreY & size > sizeY) {new_sizeY = sizeY;}
      
      if(!autoReSizeMoreY & !autoReSizeLessY) new_sizeY = pow(10, 10);
      
      new_size = min(new_sizeX, new_sizeY);
      if(new_size != pow(10, 10)) textSize(new_size);
      
    text(str, x, y);
    }
  }
}
