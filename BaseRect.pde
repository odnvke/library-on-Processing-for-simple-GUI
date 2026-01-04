class BaseRect {
  float xPos = 0, yPos = 0;
  float xSize = 0, ySize = 0;
  
  float xpos, ypos, xsize, ysize;  
  
  int modeXp = 00, modeYp = 00;
  int modeXs = 00, modeYs = 00;
  
  float diagonal;
  
  float[] pXYsXY = new float[5];
  
  //void BaseRect(){}
  
  void setRect(float xp, float yp, float xs, float ys) {
    xPos = xp; yPos = yp; xSize = xs; ySize = ys;
    pXYsXY_update();
  }
  
  void setRect(float[] pXYsXY) {
    xPos = pXYsXY[0]; yPos = pXYsXY[1]; xSize = pXYsXY[2]; ySize = pXYsXY[3];
    pXYsXY_update();
  }
  
  void setLeftTop(float x, float y) {modeXp = 10; modeYp = 10; xpos = x; ypos = y; buff();}
  void setRightTop(float x, float y) {modeXp = 12; modeYp = 10; xpos = x; ypos = y; buff();}
  void setLeftBottom(float x, float y) {modeXp = 10; modeYp = 12; xpos = x; ypos = y; buff();}
  void setRightBottom(float x, float y) {modeXp = 12; modeYp = 12; xpos = x; ypos = y; buff();}
  
  void setLeft(float x) {modeXp = 10; xpos = x; buff();}
  void setRight(float x) {modeXp = 12; xpos = x; buff();}
  void setTop(float y) {modeYp = 10; ypos = y; buff();}
  void setBottom(float y) {modeYp = 12; ypos = y; buff();}
  
  void setCenterXY(float x, float y) {modeXp = 11; modeYp = 11; xpos = x; ypos = y; buff();}
  void setCenterX(float x) {modeXp = 11; xpos = x; buff();}
  void setCenterY(float y) {modeYp = 11; xpos = y; buff();}
  
  void setSizeXY(float x, float y) {modeXs = 10; modeYs = 10; xsize = x; ysize = y; buff();}  
  void setSizeX(float x) {modeXs = 10; xsize = x; buff();}  
  void setSizeY(float y) {modeYs = 10; ysize = y; buff();}  
  void setSizeDiagonal(float d) {modeXs = 11; modeYs = 11; diagonal = d; buff();}
  void setSizeDiagonalX(float d, float x) {modeXs = 11; xsize = x; diagonal = d; buff();}
  void setSizeDiagonalY(float d, float y) {modeYs = 11; ysize = y; diagonal = d; buff();}
  
  float getLeft() {return xPos;}
  float getRight() {return xPos+xSize;}
  float getTop() {return yPos;}
  float getBottom() {return yPos+ySize;}
  float getCenterX() {return xPos+xSize/2;}
  float getCenterY() {return yPos+ySize/2;}
  float getSizeX() {return xSize;}
  float getSizeY() {return ySize;}
  
  float getDiagonal() {return diagonal;}
  
  float[] get_pXYsXY() {return pXYsXY;}
  
  private void pXYsXY_update() {
    pXYsXY[0] = xPos; pXYsXY[1] = yPos; pXYsXY[2] = xSize; pXYsXY[3] = ySize;
  }
  
  void buff() {
    if (modeXp == 10) xPos = xpos;
    else if (modeXp == 11) xPos = xpos - xSize/2;
    else if (modeXp == 12) xPos = xpos - xSize;

    if (modeYp == 10) yPos = ypos;
    else if (modeYp == 11) yPos = ypos - ySize/2;
    else if (modeYp == 12) yPos = ypos - ySize;

    if (modeXs == 11 & modeYs == 11) {xSize = diagonal * sin(45); ySize = diagonal * sin(45);}
    else if (modeXs == 11) {xSize = xsize; ySize = sqrt(diagonal*diagonal - xsize*xsize);} 
    else if (modeYs == 11) {ySize = ysize; xSize = sqrt(diagonal*diagonal - ysize*ysize);} 
    else if (modeXs == 10) xSize = xsize;
    if (modeYs == 10) ySize = ysize;
    
    pXYsXY_update();
    
    diagonal = sqrt(xSize*xSize + ySize*ySize);
  }
   
  void rectDisplay() {rect(xPos, yPos, xSize, ySize);}
  
  
  boolean collidePoint(float x, float y) {
    if ((x >= xPos & x <= xPos+xSize) & (y >= yPos & y <= yPos+ySize)) return true;
    return false;
  }
  
  private boolean collideVHLine(float x, float y, float x2, float y2) {
    if (collidePoint(x, y) | collidePoint(x2, y2)) return true;
    
    if (x == x2) {
      if (((x >= this.getLeft()) & (x <= this.getRight())) & ((min(y, y2) <= this.getTop()) & (max(y, y2) >= this.getBottom()))) return true; 
    }
    
    if (y == y2) {
      if (((y >= this.getTop()) & (y <= this.getBottom())) & ((min(x, x2) <= this.getLeft()) & (max(x, x2) >= this.getRight()))) return true; 
    }
    return false;
  }
  
  boolean collideRect(float x, float y, float xs, float ys) {
    return collide_Rect(x, y, xs, ys);
  } 
  boolean collideRect(float[] ar) {
    return collide_Rect(ar[0], ar[1], ar[2], ar[3]);
  } 
  
  boolean containsRect(float x, float y, float xs, float ys) {
    return contains_Rect(x, y, xs, ys);
  } 
  boolean containsRect(float[] ar) {
    return contains_Rect(ar[0], ar[1], ar[2], ar[3]);
  } 
  
  boolean collide_Rect(float x, float y, float xs, float ys) {  
    if (collideVHLine(x   , y   , x+xs, y   )) return true;
    if (collideVHLine(x+xs, y   , x+xs, y+ys)) return true;
    if (collideVHLine(x+xs, y+ys, x   , y+ys)) return true;
    if (collideVHLine(x   , y+ys, x   , y   )) return true;
    
    return false;
  }
  
  boolean contains_Rect(float x, float y, float xs, float ys) {  
    if (collidePoint(      x,    y   )) {
      if (collidePoint(    x,    y+ys))   {
        if (collidePoint(  x+xs, y   ))     {
          if (collidePoint(x+xs, y+ys))       {
            return true;
          }
        }
      }
    }    
    return false;
  }
  
  
}
