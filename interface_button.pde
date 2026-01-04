interface AllButton {
  String getType();
  
  void setColorClass(Color a);
  int antiCol();
  int antiChB();
  void setButtonName(String a);
  String getButtonName();
  
  void setState(boolean[] a);
  void setState(int i, boolean a);
  void setState(String i, boolean a);
  
  boolean[] getState();
  boolean getState(int i);
  boolean getState(String i);

  boolean[] getPstate();
  boolean getPState(int i);
  boolean getPState(String i);
  
  void setErrorColor(int a);
  int getErrorColor();
  
  void setColorNow(int a);
  int getColorNow();
  void setModeColNow(boolean a);
  
  String getValue();
  void setValue(int a);
  void setValue(String a);
  
  void unlock();
  void lock();
  void setLock(boolean a);
  boolean getLock();
  
  void setStrokeCol(int a);
  void setStrokeWeight(int a);
  
  
  void tick();
  
  void colorNowUpdate();
  
  void antiColorsUpdate();
  
  void display();
  
  void setRect(float xp, float yp, float xs, float ys);
  void setRect(float a[]);
  
  void setLeftTop(float x, float y);
  void setRightTop(float x, float y);
  void setLeftBottom(float x, float y);
  void setRightBottom(float x, float y);
  
  void setLeft(float x);
  void setRight(float x);
  void setTop(float y);
  void setBottom(float y);
  
  void setCenterXY(float x, float y);
  void setCenterX(float x);
  void setCenterY(float y);
  
  void setSizeXY(float x, float y);
  void setSizeX(float x);
  void setSizeY(float y);
  void setSizeDiagonal(float d);
  void setSizeDiagonalX(float d, float x);
  void setSizeDiagonalY(float d, float y);
  
  float getLeft();
  float getRight();
  float getTop();
  float getBottom();
  float getCenterX();
  float getCenterY();
  float getSizeX();
  float getSizeY();
  
  float getDiagonal();
  
  float[] get_pXYsXY();
  
  boolean collidePoint(float x, float y);
  boolean collideRect(float x, float y, float xs, float ys);
  boolean containsRect(float x, float y, float xs, float ys);
}
