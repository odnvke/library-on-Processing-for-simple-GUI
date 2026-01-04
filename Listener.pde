class Listener{
  float x, y, DX, DY, X, Y, rectX, rectY;
  
  boolean state3 = false;
  boolean state2 = false;
  boolean state1 = false;
  
  boolean pstate = false;
  
  BaseRect rect_link; 
  
  boolean mouseStartPressedThis = false;
  
  BaseRect localRect = new BaseRect();
  
  float getDX() {return DX;}
  float getDY() {return DY;}
  
  float getX() {return rectX+DX;}
  float getY() {return rectY+DY;}
  
  float getStartX() {return rectX;}
  float getStartY() {return rectY;}
  
  float getStopMouseX() {return X;}
  float getStopMouseY() {return Y;}
  
  float getStartMouseX() {return x;}
  float getStartMouseY() {return y;}
  
  boolean getState1() {return state1;}
  boolean getState2() {return state2;}
  boolean getState3() {return state3;}
  
  void setRLink(BaseRect a) {rect_link = a;}
  BaseRect getRLink() {return rect_link;}
  
  void rect(BaseRect a) {
    localRect.setRect(a.get_pXYsXY());
  }
  
  void point(float a, float x, float y) {
    rectX = x; rectY = y;
    localRect.setRect(x-a, y-a, a*2, a*2);
  }
  
  void rect(float a, float x, float y, float xs, float ys) {
    rectX = x; rectY = y;
    localRect.setRect(x-a, y-a, xs+a*2, ys+a*2);
  }
  
  void rect(int a, float[] r) {
    rectX = r[0]; rectY = r[1];
    localRect.setRect(r[0]-a, r[1]-a, r[2]+a*2, r[3]+a*2);
  }
  
  private void mouse_start() {x = mouseX;  y = mouseY;}
  private void delta() {DX = mouseX - x; DY = mouseY - y;}
  private void mouse_stop() {Y = mouseX;  Y = mouseY;}
  
  void tick() {
    pstate = state2;
    
    if (localRect.collidePoint(mouseX, mouseY) & GC.is_mouseAccess()) {
      GC.mouseBloked();
      cursor(MOVE);
      state1 = true;
      if (GC.is_mouseStartPressed()) {mouseStartPressedThis = true;  mouse_start();}
    }
    else {state1 = false;}
    
    if (mouseStartPressedThis & mousePressed) {state2 = true; delta(); GC.mouseBloked(); cursor(MOVE);}
    
    else {state2 = false; mouseStartPressedThis = false;}
      
    if (pstate & GC.is_mouseReleased()) {state3 = true; delta(); mouse_stop();}
    else {state3 = false;}
    
    
  }
  
  void display() {localRect.rectDisplay();}
}
