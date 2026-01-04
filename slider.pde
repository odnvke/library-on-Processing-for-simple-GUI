class Slider extends BaseButton {
  BaseRect lineRect = new BaseRect();
  
  boolean mouseStartPressedThis = false; 
  
  float br = 20;
  
  int input_type = 0;
  
  boolean ip_move = true;
  
  boolean mouseWheel = true;
  
  boolean intType = true;
  
  float number = 0, min = 0, max = 100, Xp, GXp, dnumber;
  
  Slider(String namee,float xp, float yp, float xs, float ys) {
    this.setRect(xp, yp, xs, ys);
    name = namee;
    
    dnumber = max - min;
    
    lineSize(40, 20);
    line_moveTo(100, 100);
    lineDispalay();
  }  
  
  void lineSize(float xs, float ys) {lineRect.setSizeXY(xs, ys);}
  
  void line_moveTo(float x, float y) {
    lineRect.setCenterX(x);
    lineRect.setCenterY(y);
  }
  
  void lineDispalay() {
    lineRect.rectDisplay();
  }
  
  void setLineGPx(float x) {GXp = x;}
  
  void setLinePx(float x) {Xp = x;}
  
  void pTick() {
    Xp = (this.getSizeX() * number) / dnumber;
    print("Xp:"+Xp+" -> ");
    Xp = GCnorm(Xp, 0, this.getSizeX());
    println(Xp);
  }
  
  void nTick() {
    number = (dnumber * Xp) / this.getSizeX();
    print("number:"+number+" -> ");
    number = GCnorm(number, min, max);
    println(number);
  }
   
  void tick(){
    if (GC.is_mouseReleased()) {mouseStartPressedThis = false;}
    
    //if (input_type == 1) {
    //  if (lineRect.collidePoint(mouseX, mouseY) & GC.is_mouseStartPressed()) {
    //    mouseStartPressedThis = true;
    //  }
      
    //  if(mouseStartPressedThis) {
    //    setLinePx(mouseX - Xp);
    //    Xp = mouseX;
    //    nTick();
    //    pTick();
    //  }
    //}
    
    if (input_type == 0) {
      if (this.collidePoint(mouseX, mouseY) & GC.is_mouseStartPressed()) {
          mouseStartPressedThis = true;
      }
      
      if(mouseStartPressedThis) {
        setLinePx(mouseX-this.getLeft());
        nTick();
        pTick();
      }
    }
    
    //if (mouseWheel & GC.is_mouseWheel() & this.collidePoint(mouseX, mouseY) & ! mousePressed) {
    //  number -= GC.get_mouseWheel();
    //  number = GCnorm(number, min, max); 
    //  pTick();
    //}
    
    
    inputTick();
    
    //if (input_type == 3) {
    //  if (this.getState("3")) {
    //    line_move(mouseX);
    //    number();
    //    pos();
    //  }
    //}
    
    colorNowUpdate();
  }
  
  void grf_rect_upd() {
    float pos = ((this.getSizeX() - br*2)*Xp) / this.getSizeX() + br;
    print("#"+pos+" ");
    //line_moveTo(GCnorm(pos, br, this.getSizeX()-br) + this.getLeft(), this.getSizeY()*0.5 + this.getTop());
    println(GCnorm(pos, br, this.getSizeX())-br);
  }
  
  void colorNowUpdate() {
    if (!control_col) {
      if (mouseStartPressedThis) col_now = colorClass.getColor(3);
      else if (state[1]) col_now = colorClass.getColor(2);
      else if (state[0]) col_now = colorClass.getColor(2);
      else col_now = error_col;
    }
    else col_now = cntrl_col;
    
    antiColorsUpdate();
  }
  
  void display() {
    grf_rect_upd();
    
    colorNowUpdate();
    fill(0,0,0);
    lineRect.rectDisplay();
    
    fill(col_now);
    rect(this.getLeft(), this.getTop(), lineRect.getLeft()-this.getLeft(), this.getSizeY());
    
    fill(colorClass.getColor(0));
    rect(lineRect.getLeft()+br*2, this.getTop(), this.getRight()-lineRect.getLeft()-br*2, this.getSizeY());
    
    fill(255,255,0);
    rect(this.getLeft(), this.getBottom()+3, this.getRight()-this.getLeft(), this.getBottom()-50);
  }
}
